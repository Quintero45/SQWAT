import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../../../core/utils/clock.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/backup_service.dart';
import 'restoring_page.dart';

/// Metadatos de la última copia (app_meta 'last_backup').
typedef LastBackup = ({DateTime at, String name, int bytes});

final lastBackupProvider = StreamProvider<LastBackup?>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.appMetaTable,
  )..where((m) => m.key.equals('last_backup'))).watchSingleOrNull().map((r) {
    if (r == null) return null;
    final j = jsonDecode(r.value) as Map<String, Object?>;
    return (
      at: DateTime.parse(j['at']! as String),
      name: j['name']! as String,
      bytes: j['bytes']! as int,
    );
  });
});

final autoBackupProvider = StreamProvider<bool>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.appMetaTable,
  )..where((m) => m.key.equals('auto_backup'))).watchSingleOrNull().map((r) => r?.value == '1');
});

String backupFileName(DateTime d) =>
    'sqwat_backup_${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}.sqwat';

String fmtSize(int b) => b >= 1024 * 1024
    ? '${(b / 1024 / 1024).toStringAsFixed(1)} MB'
    : '${(b / 1024).clamp(1, 1023).toStringAsFixed(0)} KB';

/// Copia y restaurar (F09-03).
class BackupPage extends ConsumerStatefulWidget {
  const BackupPage({super.key});

  @override
  ConsumerState<BackupPage> createState() => _BackupPageState();
}

class _BackupPageState extends ConsumerState<BackupPage> {
  bool _busy = false;

  Future<void> _meta(String key, String value) {
    final db = ref.read(databaseProvider);
    return db
        .into(db.appMetaTable)
        .insertOnConflictUpdate(AppMetaTableCompanion(key: Value(key), value: Value(value)));
  }

  Future<void> _run(Future<void> Function() f) async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await f();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _create() => _run(() async {
    final l = AppLocalizations.of(context);
    final now = ref.read(clockProvider)();
    final bytes = await ref.read(backupServiceProvider).export(now: now);
    final name = backupFileName(now);
    final ok = await ref.read(sqFilesProvider).save(name, 'application/octet-stream', bytes);
    if (!ok || !mounted) return;
    await _meta(
      'last_backup',
      jsonEncode({'at': now.toIso8601String(), 'name': name, 'bytes': bytes.length}),
    );
    unawaited(SqFeedback.cta());
    if (mounted) showSqToast(context, l.backupSaved);
  });

  Future<void> _csv() => _run(() async {
    final l = AppLocalizations.of(context);
    final now = ref.read(clockProvider)();
    final csv = await ref.read(backupServiceProvider).exportCsv();
    final name = backupFileName(
      now,
    ).replaceFirst('backup', 'series').replaceFirst('.sqwat', '.csv');
    final ok = await ref.read(sqFilesProvider).save(name, 'text/csv', utf8.encode(csv));
    if (ok && mounted) showSqToast(context, l.csvSaved);
  });

  Future<void> _restore() => _run(() async {
    final l = AppLocalizations.of(context);
    final svc = ref.read(backupServiceProvider);
    final bytes = await ref.read(sqFilesProvider).open();
    if (bytes == null || !mounted) return;
    final Map<String, Object?> doc;
    try {
      doc = svc.parse(bytes);
    } on BackupException catch (e) {
      unawaited(SqFeedback.warn());
      if (mounted) {
        showSqToast(
          context,
          e.kind == 'tooNew' ? l.backupTooNew : l.backupInvalid,
          kind: SqToastKind.error,
        );
      }
      return;
    }
    final created = DateTime.tryParse(doc['createdAt'] as String? ?? '');
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.backupConfirmTitle),
        content: Text(
          l.backupConfirmBody(
            created == null ? '—' : _fmtDay(l, created, ref.read(clockProvider)()),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancelWord)),
          TextButton(
            key: const Key('confirm-restore'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.backupConfirmOk),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    final done = await showRestoring(
      context,
      (onProgress) => svc.restore(bytes, onProgress: onProgress),
    );
    if (!mounted) return;
    if (done) {
      showSqToast(context, l.restoreDone);
      context.go(Routes.today);
    } else {
      showSqToast(context, l.restoreFailed, kind: SqToastKind.error);
    }
  });

  static String _fmtDay(AppLocalizations l, DateTime d, DateTime now) {
    final t = '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';
    final same = d.year == now.year && d.month == now.month && d.day == now.day;
    return same ? l.backupToday(t) : l.backupDateDay('${d.day}/${d.month}/${d.year}', t);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final last = ref.watch(lastBackupProvider).value;
    final auto = ref.watch(autoBackupProvider).value ?? false;
    final now = ref.watch(clockProvider)();
    return Scaffold(
      backgroundColor: c.bgBase,
      appBar: SqTopBar(title: l.backupTitle, onBack: () => context.pop()),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(SqSpace.screen, 4, SqSpace.screen, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              key: const Key('last-backup'),
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
              decoration: BoxDecoration(
                color: last == null
                    ? c.bgElevated
                    : Color.alphaBlend(c.accent.withValues(alpha: .06), c.bgElevated),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: last == null ? c.borderSubtle : c.accent.withValues(alpha: .35),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SqIcon(SqIcons.check, color: c.accent, size: 18),
                      const SizedBox(width: 8),
                      Text(
                        l.backupLast.toUpperCase(),
                        style: context.sqType.label.copyWith(fontSize: 11, color: c.accent),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    last == null
                        ? l.backupNever.toUpperCase()
                        : _fmtDay(l, last.at, now).toUpperCase(),
                    style: context.sqType.title.copyWith(fontSize: last == null ? 24 : 32),
                  ),
                  if (last != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      '${last.name} · ${fmtSize(last.bytes)}',
                      style: context.sqType.bodyM.copyWith(fontSize: 11, color: c.textSecondary),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 18),
            _Action(
              key: const Key('backup-create'),
              icon: SqIcons.repetir,
              title: l.backupCreate,
              subtitle: l.backupCreateSub,
              onTap: _busy ? null : _create,
            ),
            const SizedBox(height: 8),
            _Action(
              key: const Key('backup-restore'),
              icon: SqIcons.agua,
              title: l.backupRestore,
              subtitle: l.backupRestoreSub,
              onTap: _busy ? null : _restore,
            ),
            const SizedBox(height: 8),
            _Action(
              key: const Key('backup-csv'),
              icon: SqIcons.progreso,
              title: l.backupCsv,
              subtitle: l.backupCsvSub,
              onTap: _busy ? null : _csv,
            ),
            const SizedBox(height: 8),
            _Action(
              key: const Key('backup-import'),
              icon: SqIcons.descargar,
              title: l.backupImport,
              subtitle: l.backupImportSub,
              onTap: _busy ? null : () => context.push(Routes.importer),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
              decoration: BoxDecoration(
                color: c.bgElevated,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: c.borderSubtle),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.backupAuto,
                          style: context.sqType.bodyM.copyWith(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l.backupAutoSub,
                          style: context.sqType.bodyM.copyWith(fontSize: 11, color: c.textMuted),
                        ),
                      ],
                    ),
                  ),
                  SqToggle(
                    key: const Key('backup-auto'),
                    value: auto,
                    semanticLabel: l.backupAuto,
                    onChanged: (v) => _meta('auto_backup', v ? '1' : '0'),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.fromLTRB(0, 14, 14, 14),
              decoration: BoxDecoration(
                color: c.bgElevated,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(width: 4, height: 34, color: c.sky),
                  const SizedBox(width: 12),
                  SqIcon(SqIcons.info, color: c.sky, size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      l.backupNoCloud,
                      style: context.sqType.bodyM.copyWith(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  const _Action({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    super.key,
  });

  final String icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = context.sq;
    return Material(
      color: c.bgElevated,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap == null
            ? null
            : () {
                unawaited(SqFeedback.tap());
                onTap!();
              },
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: c.borderSubtle),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: c.bgRaised,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SqIcon(icon, color: c.accent, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title.toUpperCase(), style: context.sqType.title.copyWith(fontSize: 17)),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: context.sqType.bodyM.copyWith(fontSize: 11, color: c.textSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
