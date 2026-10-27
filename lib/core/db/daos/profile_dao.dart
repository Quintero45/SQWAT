import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables/profile_tables.dart';

part 'profile_dao.g.dart';

/// DAO = "Data Access Object": todas las consultas de un tema en un sitio.
@DriftAccessor(tables: [UserProfileTable, SettingsTable, AppMetaTable])
class ProfileDao extends DatabaseAccessor<AppDatabase> with _$ProfileDaoMixin {
  ProfileDao(super.db);

  Stream<UserProfile> watchProfile() =>
      (select(userProfileTable)..where((t) => t.id.equals('me'))).watchSingle();

  Future<UserProfile> getProfile() =>
      (select(userProfileTable)..where((t) => t.id.equals('me'))).getSingle();

  Future<void> updateProfile(UserProfileTableCompanion data) => (update(
    userProfileTable,
  )..where((t) => t.id.equals('me'))).write(data.copyWith(updatedAt: Value(DateTime.now())));

  Future<AppSettings> getSettings() =>
      (select(settingsTable)..where((t) => t.id.equals('me'))).getSingle();

  Stream<AppSettings> watchSettings() =>
      (select(settingsTable)..where((t) => t.id.equals('me'))).watchSingle();

  Future<void> updateSettings(SettingsTableCompanion data) => (update(
    settingsTable,
  )..where((t) => t.id.equals('me'))).write(data.copyWith(updatedAt: Value(DateTime.now())));

  Future<String?> getMeta(String key) async =>
      (await (select(appMetaTable)..where((t) => t.key.equals(key))).getSingleOrNull())?.value;

  Future<void> setMeta(String key, String value) => into(
    appMetaTable,
  ).insertOnConflictUpdate(AppMetaTableCompanion.insert(key: key, value: value));
}
