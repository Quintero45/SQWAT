import 'package:flutter_test/flutter_test.dart';
import 'package:sqwat/features/routines/domain/routine_draft.dart';

DraftItem _it(String k, {int sets = 3}) =>
    DraftItem(key: k, exerciseId: k, exerciseName: k, sets: sets);

void main() {
  test('move sigue la convención de ReorderableListView', () {
    final d = RoutineDraft(items: [_it('a'), _it('b'), _it('c')]);
    expect(d.move(0, 3).items.map((e) => e.key), ['b', 'c', 'a']);
    expect(d.move(2, 0).items.map((e) => e.key), ['c', 'a', 'b']);
    expect(d.move(1, 1).items.map((e) => e.key), ['a', 'b', 'c']);
  });

  test('canSave pide nombre y al menos un ejercicio; suma series', () {
    expect(const RoutineDraft(name: 'Pierna').canSave, isFalse);
    expect(RoutineDraft(name: '  ', items: [_it('a')]).canSave, isFalse);
    final d = RoutineDraft(name: 'Pierna', items: [_it('a', sets: 4), _it('b')]);
    expect(d.canSave, isTrue);
    expect(d.totalSets, 7);
    expect(d.estimatedMinutes, greaterThan(0));
    expect(d.removeAt(0).totalSets, 3);
    expect(d.update(1, (i) => i.copyWith(sets: 5)).totalSets, 9);
  });

  test('supersetGroups encadena "con siguiente" y el último no abre grupo', () {
    DraftItem it(bool next) =>
        DraftItem(key: '$next', exerciseId: 'x', exerciseName: 'x', supersetNext: next);
    expect(supersetGroups([it(true), it(false), it(false), it(true), it(true), it(false)]), [
      1,
      1,
      null,
      2,
      2,
      2,
    ]);
    expect(supersetGroups([it(false), it(true)]), [null, null]);
  });
}
