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
  Future<void> completeOnboarding([
    OnboardingDraft draft = const OnboardingDraft(),
    bool tutorialDone = true,
  ]) => _db.transaction(() async {
    await _db.profileDao.updateProfile(
      UserProfileTableCompanion(
        onboardingDone: const Value(true),
        name: Value(draft.name?.trim().isEmpty ?? true ? null : draft.name!.trim()),
        goal: Value(draft.goal),
        level: Value(draft.level),
        daysPerWeek: Value(draft.daysPerWeek),
        equipmentProfile: Value(draft.equipment),
        units: Value(draft.units),
        bodyweightKg: Value(draft.bodyweightKg),
        gender: Value(draft.gender),
        ageYears: Value(draft.ageYears),
        heightCm: Value(draft.heightCm),
        tutorialDone: Value(tutorialDone),
      ),
    );
    await _db.delete(_db.injuries).go();
    for (final m in draft.injuries) {
      await _db
          .into(_db.injuries)
          .insert(
            InjuriesCompanion.insert(
              zone: m.zone,
              severity: Value(m.severity),
              chronic: Value(m.chronic),
            ),
          );
    }
    final d = draft.defaults;
    await _db.profileDao.updateSettings(
      SettingsTableCompanion(
        defaultSets: Value(d.sets),
        defaultReps: Value(d.reps),
        defaultRestSec: Value(d.restSec),
      ),
    );
  });

  /// Perfil (Fase 7C): equipo disponible. El generador de planes lo usa.
  Future<void> setEquipment(String profile) =>
      _db.profileDao.updateProfile(UserProfileTableCompanion(equipmentProfile: Value(profile)));

  Future<void> setTutorialDone() =>
      _db.profileDao.updateProfile(const UserProfileTableCompanion(tutorialDone: Value(true)));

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
