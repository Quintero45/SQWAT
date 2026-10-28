import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';
import '../domain/onboarding_draft.dart';

/// Repositorio de perfil y ajustes: la UI habla con esto, nunca con el DAO.
/// Si mañana hay sincronización en la nube, solo cambia esta clase.
class ProfileRepository {
  ProfileRepository(this._db);

  final AppDatabase _db;

  Stream<bool> watchOnboardingDone() =>
      _db.profileDao.watchProfile().map((p) => p.onboardingDone).distinct();

  Stream<UserProfile> watchProfile() => _db.profileDao.watchProfile();

  /// Guarda TODO el onboarding (F01) y los valores por defecto derivados, en una
  /// transacción: o queda todo guardado o nada (tarea 1.9).
  Future<void> completeOnboarding([OnboardingDraft draft = const OnboardingDraft()]) =>
      _db.transaction(() async {
        await _db.profileDao.updateProfile(
          UserProfileTableCompanion(
            onboardingDone: const Value(true),
            name: Value(draft.name?.trim().isEmpty ?? true ? null : draft.name!.trim()),
            goal: Value(draft.goal),
            level: Value(draft.level),
            daysPerWeek: Value(draft.daysPerWeek),
            units: Value(draft.units),
            bodyweightKg: Value(draft.bodyweightKg),
          ),
        );
        final d = draft.defaults;
        await _db.profileDao.updateSettings(
          SettingsTableCompanion(
            defaultSets: Value(d.sets),
            defaultReps: Value(d.reps),
            defaultRestSec: Value(d.restSec),
          ),
        );
      });

  Stream<AppSettings> watchSettings() => _db.profileDao.watchSettings();
}

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepository(ref.watch(databaseProvider)),
);

final profileProvider = StreamProvider<UserProfile>(
  (ref) => ref.watch(profileRepositoryProvider).watchProfile(),
);

final settingsProvider = StreamProvider<AppSettings>(
  (ref) => ref.watch(profileRepositoryProvider).watchSettings(),
);
