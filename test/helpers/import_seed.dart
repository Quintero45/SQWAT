import 'dart:convert';
import 'dart:typed_data';

import 'package:sqwat/features/backup/data/backup_service.dart';

/// CSV estilo Strong: [workouts] entrenos desde 2019, 3 ejercicios × 3 series (+1 calentamiento).
String strongCsv({int workouts = 214}) {
  const names = [
    'Squat (Barbell)',
    'Bench Press (Barbell)',
    'Deadlift (Barbell)',
    'Overhead Press (Barbell)',
    'Lat Pulldown (Cable)',
    'Bicep Curl (Dumbbell)',
    'Leg Press (Machine)',
    'Landmine Press',
    'Sissy Squat',
    'Cable Y Raise',
  ];
  final b = StringBuffer(
    'Date;Workout Name;Duration;Exercise Name;Set Order;Weight;Reps;Distance;Seconds;Notes;'
    'Workout Notes;RPE\n',
  );
  final start = DateTime(2019, 3, 4, 18);
  for (var w = 0; w < workouts; w++) {
    final d = start.add(Duration(days: w * 13));
    final ds = '${d.year}-${_two(d.month)}-${_two(d.day)} ${_two(d.hour)}:00:00';
    for (var e = 0; e < 3; e++) {
      final name = names[(w + e * 3) % names.length];
      final kg = 40 + (w ~/ 4) * 1.25 + e * 10;
      b.writeln('$ds;Entreno ${w % 3 + 1};1h;"$name";W;${(kg / 2).toStringAsFixed(1)};8;;;;;');
      for (var s = 1; s <= 3; s++) {
        b.writeln(
          '$ds;Entreno ${w % 3 + 1};1h;"$name";$s;${kg.toStringAsFixed(2)};${6 + s};;;;;${7 + s}',
        );
      }
    }
  }
  return b.toString();
}

String _two(int v) => v.toString().padLeft(2, '0');

/// Selector falso: devuelve siempre el mismo archivo.
class FakeCsvFiles extends SqFiles {
  FakeCsvFiles(this.name, String text) : bytes = Uint8List.fromList(utf8.encode(text));
  final String name;
  final Uint8List bytes;
  @override
  Future<(String, Uint8List)?> openNamed() async => (name, bytes);
}
