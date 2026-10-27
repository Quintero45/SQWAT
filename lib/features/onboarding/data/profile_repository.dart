import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';

/// Repositorio de perfil y ajustes: la UI habla con esto, nunca con el DAO.
/// Si mañana hay sincronización en la nube, solo cambia esta clase.
class ProfileRepository {
  ProfileRepository(this._db);

  final AppDatabase _db;

  Stream<bool> watchOnboardingDone() =>
      _db.profileDao.watchProfile().map((p) => p.onboardingDone).distinct();

  Future<void> completeOnboarding({String? goal, String? level, int? daysPerWeek}) =>
      _db.profileDao.updateProfile(
        UserProfileTableCompanion(
          onboardingDone: const Value(true),
          goal: Value.absentIfNull(goal),
          level: Value.absentIfNull(level),
          daysPerWeek: Value.absentIfNull(daysPerWeek),
        ),
      );

  Stream<AppSettings> watchSettings() => _db.profileDao.watchSettings();
}

final profileRepositoryProvider = Provider<ProfileRepository>(
  (ref) => ProfileRepository(ref.watch(databaseProvider)),
);
