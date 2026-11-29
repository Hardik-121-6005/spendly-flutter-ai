import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/money.dart';
import '../expense_form/expense_form_screen.dart';
import 'expenses_view_model.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ExpensesViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Spendly')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('This month'),
            trailing: Text(formatCents(vm.monthTotalCents),
                style: Theme.of(context).textTheme.headlineSmall),
          ),
          if (vm.expenses.isEmpty)
            const Padding(
              padding: EdgeInsets.all(32),
              child: Text('No expenses yet. Tap + to add one.'),
            ),
          for (final e in vm.expenses)
            Dismissible(
              key: ValueKey(e.id),
              onDismissed: (_) => vm.remove(e.id!),
              child: ListTile(
                title: Text(e.title),
                subtitle: Text(e.category),
                trailing: Text(formatCents(e.amountCents)),
                onTap: () => Navigator.push(context, MaterialPageRoute(
                    builder: (_) => ExpenseFormScreen(expense: e))),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: 'Add expense',
        onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const ExpenseFormScreen())),
        child: const Icon(Icons.add),
      ),
    );
  }
}
