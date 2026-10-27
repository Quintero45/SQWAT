import 'dart:convert';

import 'package:drift/drift.dart';

/// Convierte `List<String>` <-> TEXT JSON (docs/03: "listas pequeñas como JSON").
class StringListConverter extends TypeConverter<List<String>, String> {
  const StringListConverter();

  @override
  List<String> fromSql(String fromDb) =>
      (jsonDecode(fromDb) as List<dynamic>).map((e) => e as String).toList();

  @override
  String toSql(List<String> value) => jsonEncode(value);
}
