import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/sqwat_theme.dart';
import '../../../core/db/app_database.dart';
import '../../../core/db/db_providers.dart';

/// Preferencias de tema (F09-02), guardadas en `app_meta` → viajan en la copia.
@immutable
class ThemePrefs {
  const ThemePrefs({this.light = false, this.accent = SqAccent.volt, this.followSystem = false});

  final bool light;
  final SqAccent accent;
  final bool followSystem;

  /// Modo efectivo según el sistema si "Seguir tema del sistema" está activo.
  bool isLight(Brightness platform) => followSystem ? platform == Brightness.light : light;

  ThemeData theme(Brightness platform) => SqwatTheme.build(
    (isLight(platform) ? SqwatColors.light : SqwatColors.dark).withAccent(accent),
  );
}

const _kLight = 'theme_light', _kAccent = 'theme_accent', _kSystem = 'theme_system';

final themePrefsProvider = StreamProvider<ThemePrefs>((ref) {
  final db = ref.watch(databaseProvider);
  return (db.select(
    db.appMetaTable,
  )..where((m) => m.key.isIn([_kLight, _kAccent, _kSystem]))).watch().map((rows) {
    final m = {for (final r in rows) r.key: r.value};
    return ThemePrefs(
      light: m[_kLight] == '1',
      followSystem: m[_kSystem] == '1',
      accent: SqAccent.values.firstWhere((a) => a.name == m[_kAccent], orElse: () => SqAccent.volt),
    );
  });
});

class ThemePrefsRepository {
  ThemePrefsRepository(this._db);
  final AppDatabase _db;

  Future<void> _set(String k, String v) => _db
      .into(_db.appMetaTable)
      .insertOnConflictUpdate(AppMetaTableCompanion(key: Value(k), value: Value(v)));

  Future<void> setLight(bool v) => _set(_kLight, v ? '1' : '0');
  Future<void> setAccent(SqAccent a) => _set(_kAccent, a.name);
  Future<void> setFollowSystem(bool v) => _set(_kSystem, v ? '1' : '0');
}

final themePrefsRepositoryProvider = Provider<ThemePrefsRepository>(
  (ref) => ThemePrefsRepository(ref.watch(databaseProvider)),
);
