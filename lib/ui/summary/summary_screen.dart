import 'package:fl_chart/fl_chart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../core/money.dart';
import '../home/expenses_view_model.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final totals = context.watch<ExpensesViewModel>().totalsByCategory;
    final colors = Colors.primaries;
    final entries = totals.entries.toList();
    return Scaffold(
      appBar: AppBar(title: const Text('This month')),
      body: entries.isEmpty
          ? const Center(child: Text('Nothing to show yet'))
          : Column(children: [
              SizedBox(
                height: 240,
                child: PieChart(PieChartData(sections: [
                  for (var i = 0; i < entries.length; i++)
                    PieChartSectionData(
                      value: entries[i].value.toDouble(),
                      color: colors[i % colors.length],
                      title: entries[i].key,
                    ),
                ])),
              ),
              for (final e in entries)
                ListTile(title: Text(e.key), trailing: Text(formatCents(e.value))),
            ]),
    );
  }
}
