import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:spendly/data/repositories/expense_repository.dart';
import 'package:spendly/domain/models/expense.dart';
import 'package:spendly/main.dart';

class FakeExpenseRepository implements ExpenseRepository {
  final _items = <Expense>[];
  @override
  Future<List<Expense>> getAll() async => List.of(_items);
  @override
  Future<void> save(Expense e) async => _items.add(e);
  @override
  Future<void> delete(int id) async => _items.removeWhere((e) => e.id == id);
}

void main() {
  testWidgets('adds an expense to the list', (tester) async {
    await tester.pumpWidget(SpendlyApp(repository: FakeExpenseRepository()));
    await tester.tap(find.byTooltip('Add expense'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('amount')), '12.50');
    await tester.enterText(find.byKey(const Key('title')), 'Lunch');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('Lunch'), findsOneWidget);
  });
}
