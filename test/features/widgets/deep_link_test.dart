import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/app/app.dart';
import 'package:sqwat/features/widgets/deep_links.dart';
import 'package:sqwat/features/workout/data/workout_repository.dart';

import '../../helpers/app_harness.dart';
import '../../helpers/recovery_seed.dart';
import '../../helpers/test_db.dart';

final _open = FutureProvider.family<void, String>(openDeepLink);

void main() {
  testWidgets('widget Hoy: EMPEZAR (sqwat://open?to=/start/<rutina>) abre el entreno de hoy', (
    t,
  ) async {
    final db = await seededDb(t);
    final ids = await t.runAsync(() => seedPpl(db));
    final c = await pumpSqwat(t, db);
    await t.runAsync(() => c.read(_open('/start/${ids!.first}').future));
    await settle(t);
    final s = await t.runAsync(() => WorkoutRepository(db).activeSession());
    expect(s?.routineId, ids!.first);
    expect(c.read(routerProvider).state.matchedLocation, startsWith('/entreno/'));
    // Segundo toque: no crea otra sesión, reabre la activa.
    await t.runAsync(() => c.read(_open('/start/${ids.last}').future));
    await settle(t);
    final s2 = await t.runAsync(() => WorkoutRepository(db).activeSession());
    expect(s2?.id, s!.id);
    await tearDownApp(t, c, db);
  });
}
