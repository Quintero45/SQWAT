import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/utils/clock.dart';
import '../../../core/widgets/widgets.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/photos_repository.dart';
import '../domain/body_math.dart';
import 'no_space_page.dart';

/// F07-03: comparar antes/después y todas las fotos. Toca una miniatura para
/// ponerla en la comparación; mantén pulsada para borrarla.
class PhotosTab extends ConsumerStatefulWidget {
  const PhotosTab({super.key});

  @override
  ConsumerState<PhotosTab> createState() => _PhotosTabState();
}

class _PhotosTabState extends ConsumerState<PhotosTab> {
  String? _before;
  String? _after;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final c = context.sq;
    final photos = ref.watch(photosProvider).value ?? const <ProgressPhoto>[];
    ProgressPhoto? byId(String? id) => photos.where((p) => p.id == id).firstOrNull;
    final after = byId(_after) ?? photos.firstOrNull;
    final before = byId(_before) ?? (photos.length > 1 ? photos.last : null);
    return ListView(
      padding: const EdgeInsets.fromLTRB(SqSpace.screen, 0, SqSpace.screen, 96),
      children: [
        Text(l.compareLabel, style: context.sqType.caps.copyWith(color: c.textSecondary)),
        const SizedBox(height: 10),
        SizedBox(
          height: 230,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Row(
                spacing: 8,
                children: [
                  Expanded(child: _PhotoCard(photo: before, tint: false)),
                  Expanded(child: _PhotoCard(photo: after, tint: true)),
                ],
              ),
              Container(
                width: 22,
                height: 28,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: c.accent, borderRadius: BorderRadius.circular(4)),
                child: Text(
                  l.vsWord,
                  style: context.sqType.caps.copyWith(
                    color: c.textOnAccent,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0,
                    fontSize: 9,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Row(
          children: [
            Expanded(
              child: Text(
                l.allPhotos(photos.length),
                style: context.sqType.caps.copyWith(color: c.textSecondary),
              ),
            ),
            Text(l.onlyThisPhone, style: context.sqType.bodyM.copyWith(color: c.textMuted)),
          ],
        ),
        const SizedBox(height: 10),
        if (photos.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l.noPhotosBody,
              style: context.sqType.bodyM.copyWith(color: c.textSecondary),
            ),
          )
        else
          GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 0.78,
            children: [
              for (final p in photos)
                SqPressable(
                  key: Key('photo-${p.id}'),
                  onTap: () {
                    unawaited(SqFeedback.tap());
                    setState(() {
                      if (before != null && p.date.compareTo(before.date) < 0) {
                        _before = p.id;
                      } else {
                        _after = p.id;
                      }
                    });
                  },
                  onLongPress: () => unawaited(_confirmDelete(p)),
                  child: _PhotoCard(
                    photo: p,
                    tint: false,
                    small: true,
                    selected: p.id == after?.id || p.id == before?.id,
                  ),
                ),
            ],
          ),
      ],
    );
  }

  Future<void> _confirmDelete(ProgressPhoto p) async {
    final l = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.deletePhotoQ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancelWord)),
          TextButton(
            key: const Key('confirm-delete-photo'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.deleteWord, style: TextStyle(color: context.sq.danger)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(photosRepositoryProvider).delete(p);
    if (mounted) showSqToast(context, l.photoDeleted, kind: SqToastKind.info);
  }
}

class _PhotoCard extends ConsumerWidget {
  const _PhotoCard({
    required this.photo,
    required this.tint,
    this.small = false,
    this.selected = false,
  });
  final ProgressPhoto? photo;
  final bool tint;
  final bool small;
  final bool selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final c = context.sq;
    final p = photo;
    final date = p == null ? null : parseYmd(p.date);
    final tag = date == null
        ? null
        : small
        ? '${date.day}/${date.month}'
        : AppLocalizations.of(context).dayMonthUpper(date.day, _month(context, date.month));
    final bg = tint ? const Color(0xFF1E3A2A) : c.bgRaised;
    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(small ? 10 : 12),
        border: Border.all(color: selected ? c.accent : c.borderSubtle, width: selected ? 1.5 : 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (p == null)
            const _Silhouette()
          else
            FutureBuilder<File>(
              future: ref.read(photosRepositoryProvider).fileOf(p),
              builder: (_, s) => s.hasData && s.data!.existsSync()
                  ? Image.file(
                      s.data!,
                      fit: BoxFit.cover,
                      cacheWidth: small ? 240 : 600,
                      errorBuilder: (_, _, _) => const _Silhouette(),
                    )
                  : const _Silhouette(),
            ),
          if (tag != null)
            Positioned(
              left: small ? 6 : 8,
              top: small ? 6 : 8,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                decoration: BoxDecoration(color: c.bgBase, borderRadius: BorderRadius.circular(4)),
                child: Text(
                  tag,
                  style: context.sqType.caps.copyWith(
                    color: c.textPrimary,
                    fontSize: small ? 8 : 9,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  static String _month(BuildContext context, int m) =>
      AppLocalizations.of(context).monthsShort.split(',')[m - 1].toUpperCase();
}

/// Maniquí de relleno (cabeza + torso) como en Figma, mientras no hay imagen.
class _Silhouette extends StatelessWidget {
  const _Silhouette();

  @override
  Widget build(BuildContext context) => CustomPaint(painter: _SilPainter(context.sq.textMuted));
}

class _SilPainter extends CustomPainter {
  _SilPainter(this.c);
  final Color c;

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()..color = c.withValues(alpha: 0.55);
    final cx = s.width / 2;
    final r = s.width * 0.11;
    canvas.drawCircle(Offset(cx, s.height * 0.38), r, p);
    final w = s.width * 0.42;
    final top = s.height * 0.38 + r * 1.5;
    final body = Path()
      ..moveTo(cx - w / 2, s.height)
      ..lineTo(cx - w / 2, top + w * 0.5)
      ..quadraticBezierTo(cx - w / 2, top, cx, top)
      ..quadraticBezierTo(cx + w / 2, top, cx + w / 2, top + w * 0.5)
      ..lineTo(cx + w / 2, s.height)
      ..close();
    canvas.drawPath(body, p);
  }

  @override
  bool shouldRepaint(_SilPainter o) => o.c != c;
}

/// Cámara o galería, guardar y (si el disco está lleno) mostrar F10-04.
Future<void> addProgressPhoto(BuildContext context, WidgetRef ref) async {
  final l = AppLocalizations.of(context);
  final camera = await showSqSheet<bool>(
    context,
    title: l.addPhoto,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        Builder(
          builder: (ctx) => SqButton(
            key: const Key('photo-camera'),
            label: l.takePhoto.toUpperCase(),
            onPressed: () => Navigator.pop(ctx, true),
          ),
        ),
        Builder(
          builder: (ctx) => SqButton(
            key: const Key('photo-gallery'),
            label: l.fromGallery.toUpperCase(),
            variant: SqButtonVariant.secondary,
            onPressed: () => Navigator.pop(ctx, false),
          ),
        ),
      ],
    ),
  );
  if (camera == null || !context.mounted) return;
  try {
    final bytes = await ref.read(photoPickerProvider)(camera: camera);
    if (bytes == null) return;
    await ref.read(photosRepositoryProvider).add(bytes, ref.read(clockProvider)());
    unawaited(SqFeedback.cta());
    if (context.mounted) showSqToast(context, l.photoSaved);
  } on NoSpaceException {
    if (context.mounted) await showNoSpace(context);
  } on Exception {
    if (context.mounted) showSqToast(context, l.photoPickError, kind: SqToastKind.error);
  }
}
