import 'package:material_ui/material_ui.dart';

import '../../data/repositories/expense_repository.dart';
import '../../domain/models/expense.dart';

class ExpensesViewModel extends ChangeNotifier {
  ExpensesViewModel(this._repository);
  final ExpenseRepository _repository;

  List<Expense> _expenses = [];
  List<Expense> get expenses => List.unmodifiable(_expenses);

  List<Expense> get thisMonth {
    final now = DateTime.now();
    return _expenses
        .where((e) => e.date.year == now.year && e.date.month == now.month)
        .toList();
  }

  int get monthTotalCents => thisMonth.fold(0, (sum, e) => sum + e.amountCents);

  Map<String, int> get totalsByCategory {
    final totals = <String, int>{};
    for (final e in thisMonth) {
      totals[e.category] = (totals[e.category] ?? 0) + e.amountCents;
    }
    return totals;
  }

  Future<void> load() async {
    _expenses = await _repository.getAll();
    notifyListeners();
  }

  Future<void> save(Expense expense) async {
    await _repository.save(expense);
    await load();
  }

  Future<void> remove(int id) async {
    await _repository.delete(id);
    await load();
  }
}
