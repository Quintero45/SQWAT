import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../db/app_database.dart';
import '../db/db_providers.dart';
import 'sq_feedback.dart';

typedef FxSettings = ({bool sound, bool haptics});

/// Interruptores de Sonidos / Vibración (Perfil). Se guardan en `app_meta`
/// ('fx_sound', 'fx_haptics'; '0' = apagado) y se copian a [SqFeedback].
class FeedbackSettings extends Notifier<FxSettings> {
  @override
  FxSettings build() {
    _load();
    return (sound: SqFeedback.soundOn, haptics: SqFeedback.hapticsOn);
  }

  Future<void> _load() async {
    await loadFeedbackSettings(ref.read(databaseProvider));
    state = (sound: SqFeedback.soundOn, haptics: SqFeedback.hapticsOn);
  }

  Future<void> setSound(bool on) async {
    SqFeedback.soundOn = on;
    state = (sound: on, haptics: state.haptics);
    await ref.read(databaseProvider).profileDao.setMeta('fx_sound', on ? '1' : '0');
  }

  Future<void> setHaptics(bool on) async {
    SqFeedback.hapticsOn = on;
    state = (sound: state.sound, haptics: on);
    await ref.read(databaseProvider).profileDao.setMeta('fx_haptics', on ? '1' : '0');
    if (on) await SqFeedback.tap();
  }
}

/// Lee los ajustes guardados (por defecto: todo activado).
Future<void> loadFeedbackSettings(AppDatabase db) async {
  SqFeedback.soundOn = await db.profileDao.getMeta('fx_sound') != '0';
  SqFeedback.hapticsOn = await db.profileDao.getMeta('fx_haptics') != '0';
}

final feedbackSettingsProvider = NotifierProvider<FeedbackSettings, FxSettings>(
  FeedbackSettings.new,
);
