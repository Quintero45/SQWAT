import 'dart:ffi';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:sqlite3/open.dart';
import 'package:sqwat/core/db/app_database.dart';

bool _configured = false;

/// BD en memoria para tests: cada test empieza con una BD vacía y limpia.
///
/// En el PC (no en el teléfono) SQLite debe existir en el sistema. Windows no
/// trae `sqlite3.dll`, pero sí `winsqlite3.dll` (misma API), así que la usamos.
AppDatabase newTestDatabase() {
  configureTestSqlite();
  return AppDatabase(NativeDatabase.memory());
}

/// Dice a sqlite3 qué librería del sistema abrir (Windows/Linux). Idempotente.
void configureTestSqlite() {
  if (!_configured) {
    _configured = true;
    if (Platform.isWindows) {
      open.overrideFor(OperatingSystem.windows, () {
        try {
          return DynamicLibrary.open('sqlite3.dll');
        } on ArgumentError {
          return DynamicLibrary.open('winsqlite3.dll');
        }
      });
    }
    if (Platform.isLinux) {
      open.overrideFor(OperatingSystem.linux, () {
        try {
          return DynamicLibrary.open('libsqlite3.so');
        } on ArgumentError {
          return DynamicLibrary.open('libsqlite3.so.0');
        }
      });
    }
    // Varios AppDatabase en el mismo proceso de test son intencionales.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  }
}
