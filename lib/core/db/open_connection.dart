import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Abre `sqwat.sqlite` en la carpeta privada de la app.
/// `createInBackground` ejecuta SQL en otro isolate: la UI no se traba.
QueryExecutor openAppConnection() => LazyDatabase(() async {
  final dir = await getApplicationDocumentsDirectory();
  final file = File(p.join(dir.path, 'sqwat.sqlite'));
  return NativeDatabase.createInBackground(file);
});
