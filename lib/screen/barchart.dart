import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:transactionproject/models/transaction.dart';

class MangoBarChart extends StatelessWidget {
  final List<Transaction> transaction;

  const MangoBarChart({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    final income = transaction
        .where((t) => t.type == "Income")
        .fold<double>(0, (sum, t) => sum + t.amount);

    final expense = transaction
        .where((t) => t.type == "Expense")
        .fold<double>(0, (sum, t) => sum + t.amount);

    return SizedBox(
      height: 400,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BarChart(
          BarChartData(
            alignment: BarChartAlignment.spaceEvenly,
            maxY: (income > expense ? income : expense) + 100,
            barTouchData: BarTouchData(
              enabled: true,
              touchTooltipData: BarTouchTooltipData(
                
                getTooltipItem: (group, groupIndex, rod, rodIndex) {
                  return BarTooltipItem(
                    "₹ ${rod.toY.toStringAsFixed(2)}",
                    const TextStyle(color: Colors.white, fontSize: 14),
                  );
                },
              ),
            ),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 40,
                  getTitlesWidget: (value, meta) {
                    return Text(
                      value.toInt().toString(),
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w500),
                    );
                  },
                ),
              ),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, meta) {
                    switch (value.toInt()) {
                      case 0:
                        return const Text("Income",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green));
                      case 1:
                        return const Text("Expense",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, color: Colors.red));
                    }
                    return const Text("");
                  },
                ),
              ),
              rightTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              topTitles:
                  const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: const FlGridData(show: false),
            borderData: FlBorderData(
              show: true,
              border: const Border(
                bottom: BorderSide(width: 1, color: Colors.black54),
                left: BorderSide(width: 1, color: Colors.black54),
                right: BorderSide.none,
                top: BorderSide.none,
              ),
            ),
            barGroups: [
              BarChartGroupData(
                x: 0,
                barRods: [
                  BarChartRodData(
                    toY: income,
                    gradient: const LinearGradient(
                      colors: [Colors.green, Colors.lightGreen],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                    width: 40,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ],
              ),
              BarChartGroupData(
                x: 1,
                barRods: [
                  BarChartRodData(
                    toY: expense,
                    gradient: const LinearGradient(
                      colors: [Colors.red, Colors.orange],
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                    ),
                                                                 width: 40,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ],
              ),
            ],
          ),
         
        ),
      ),
    );
  }
}
