import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'data/repositories/expense_repository.dart';
import 'data/services/database_service.dart';
import 'ui/home/expenses_view_model.dart';
import 'ui/home/home_screen.dart';
import 'ui/settings/settings_screen.dart';
import 'ui/summary/summary_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final db = await openSpendlyDatabase();
  runApp(SpendlyApp(repository: SqliteExpenseRepository(db)));
}

class SpendlyApp extends StatelessWidget {
  const SpendlyApp({super.key, required this.repository});
  final ExpenseRepository repository;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ExpensesViewModel(repository)..load(),
      child: MaterialApp(
        title: 'Spendly',
        theme: ThemeData(colorSchemeSeed: const Color(0xFF0F9D76)),
        home: const MainTabs(),
      ),
    );
  }
}

class MainTabs extends StatefulWidget {
  const MainTabs({super.key});

  @override
  State<MainTabs> createState() => _MainTabsState();
}

class _MainTabsState extends State<MainTabs> {
  int _tab = 0;
  static const _screens = [HomeScreen(), SummaryScreen(), SettingsScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.receipt_long), label: 'Expenses'),
          NavigationDestination(icon: Icon(Icons.pie_chart), label: 'Summary'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
