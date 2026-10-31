import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/db_providers.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../achievements/domain/catalog.dart';
import '../../stats/data/stats_repository.dart';
import '../../streak/domain/streak.dart';
import '../application/share_image_service.dart';
import '../data/share_repository.dart';
import '../domain/share_models.dart';
import '../presentation/share_art.dart';

/// Qué se comparte: un entreno, un logro o la racha.
sealed class ShareSubject {
  const ShareSubject();
  String get key;
}

class WorkoutSubject extends ShareSubject {
  const WorkoutSubject(this.sessionId);
  final String sessionId;
  @override
  String get key => 'w:$sessionId';
}

class AchievementSubject extends ShareSubject {
  const AchievementSubject(this.id);
  final String id;
  @override
  String get key => 'a:$id';
}

class StreakSubject extends ShareSubject {
  const StreakSubject();
  @override
  String get key => 'streak';
}

ShareSubject subjectFromKey(String k) => k == 'streak'
    ? const StreakSubject()
    : k.startsWith('a:')
    ? AchievementSubject(k.substring(2))
    : WorkoutSubject(k.substring(2));

class ShareEditorState {
  const ShareEditorState({
    required this.template,
    required this.format,
    required this.options,
    this.workout,
    this.achievement,
    this.streak,
    this.icon,
    this.loading = true,
  });

  final ShareTemplate template;
  final ShareFormat format;
  final ShareOptions options;
  final WorkoutShareData? workout;
  final AchievementShareData? achievement;
  final StreakShareData? streak;

  /// Icono del logro ya convertido a Picture en el color del fondo actual.
  final ui.Picture? icon;
  final bool loading;

  ShareEditorState copyWith({
    ShareTemplate? template,
    ShareFormat? format,
    ShareOptions? options,
    WorkoutShareData? workout,
    AchievementShareData? achievement,
    StreakShareData? streak,
    ui.Picture? icon,
    bool? loading,
  }) => ShareEditorState(
    template: template ?? this.template,
    format: format ?? this.format,
    options: options ?? this.options,
    workout: workout ?? this.workout,
    achievement: achievement ?? this.achievement,
    streak: streak ?? this.streak,
    icon: icon ?? this.icon,
    loading: loading ?? this.loading,
  );
}

/// Estado del editor F14-01/02/04/05. Recuerda la última elección (share_prefs):
/// la próxima vez basta 1 toque para compartir igual.
class ShareController extends Notifier<ShareEditorState> {
  ShareController(this.subjectKey);
  final String subjectKey;
  ShareSubject get subject => subjectFromKey(subjectKey);

  @override
  ShareEditorState build() {
    final s = subject;
    final initial = switch (s) {
      AchievementSubject() => ShareTemplate.achievement,
      StreakSubject() => ShareTemplate.streak,
      WorkoutSubject() => ShareTemplate.poster,
    };
    unawaited(_load());
    return ShareEditorState(
      template: initial,
      format: s is StreakSubject ? ShareFormat.story : ShareFormat.post,
      options: ShareOptions(bg: s is StreakSubject ? ShareBg.volt : initial.naturalBg),
    );
  }

  ShareRepository get _repo => ref.read(shareRepositoryProvider);

  Future<void> _load() async {
    final p = await _repo.prefs();
    final s = subject;
    var next = state;
    switch (s) {
      case WorkoutSubject(:final sessionId):
        var tpl = ShareTemplate.fromCode(p.template);
        if (tpl == ShareTemplate.achievement) tpl = ShareTemplate.poster;
        next = next.copyWith(
          template: tpl,
          format: ShareFormat.fromCode(p.format),
          options: ShareOptions(
            showWeight: p.showWeight,
            prBadge: p.prBadge,
            bg: ShareBg.values.byName(p.background),
          ),
          workout: await _repo.workout(sessionId),
        );
        next = next.copyWith(streak: await _streak());
      case AchievementSubject(:final id):
        final d = achievementCatalog.firstWhere((d) => d.id == id);
        final db = ref.read(databaseProvider);
        final row = await (db.select(
          db.achievements,
        )..where((a) => a.id.equals(id))).getSingleOrNull();
        next = next.copyWith(
          achievement: AchievementShareData(
            id: d.id,
            title: d.title,
            description: d.description,
            iconName: d.icon,
            unlockedAt: row?.unlockedAt,
          ),
        );
        next = next.copyWith(icon: await _icon(d.icon, next.options.bg));
      case StreakSubject():
        next = next.copyWith(streak: await _streak());
    }
    if (ref.mounted) state = next.copyWith(loading: false);
  }

  Future<StreakShareData> _streak() async {
    final r = (await ref.read(statsRepositoryProvider).load()).streakResult;
    return _repo.streak(
      r ?? const StreakResult(current: 0, best: 0, days: {}, newFreezes: {}, freezeAvailable: true),
    );
  }

  Future<ui.Picture> _icon(String name, ShareBg bg) =>
      ShareIcons.load(rootBundle, name, shareIconColor(bg));

  void setTemplate(ShareTemplate t) {
    // El fondo elegido se mantiene al cambiar de plantilla (como en F14-01: todas Volt).
    state = state.copyWith(template: t);
    _persist();
  }

  void setFormat(ShareFormat f) {
    state = state.copyWith(format: f);
    _persist();
  }

  void setShowWeight(bool v) {
    state = state.copyWith(options: state.options.copyWith(showWeight: v));
    _persist();
  }

  void setPrBadge(bool v) {
    state = state.copyWith(options: state.options.copyWith(prBadge: v));
    _persist();
  }

  Future<void> setBg(ShareBg bg) async {
    state = state.copyWith(options: state.options.copyWith(bg: bg));
    final a = state.achievement;
    if (a != null) {
      final pic = await _icon(a.iconName, bg);
      if (ref.mounted) state = state.copyWith(icon: pic);
    }
    _persist();
  }

  void _persist() {
    // Solo el entreno recuerda plantilla/opciones; logro y racha usan sus defaults.
    if (subject is! WorkoutSubject) return;
    unawaited(
      _repo.savePrefs(
        template: state.template,
        format: state.format,
        showWeight: state.options.showWeight,
        prBadge: state.options.prBadge,
        background: state.options.bg,
      ),
    );
  }

  /// Arte con el estado actual (preview y PNG salen del MISMO widget).
  ShareArt art(AppLocalizations l, {ShareTemplate? template}) => ShareArt(
    l: l,
    template: template ?? state.template,
    format: state.format,
    options: state.options,
    workout: state.workout,
    achievement: state.achievement,
    streak: state.streak,
    icon: state.icon,
  );

  String get fileName {
    final stamp = DateTime.now().millisecondsSinceEpoch;
    return 'sqwat_${state.template.name}_${state.format.code}_$stamp.png';
  }
}

final shareControllerProvider = NotifierProvider.autoDispose
    .family<ShareController, ShareEditorState, String>(ShareController.new);
