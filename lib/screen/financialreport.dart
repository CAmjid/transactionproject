import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:transactionproject/models/transaction.dart';
import 'package:transactionproject/screen/barchart.dart';
import 'package:transactionproject/widgets/apptext.dart';

class Financialreport extends StatelessWidget {
  const Financialreport({super.key});

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Transaction>('transactions');

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const AppText(
          name: 'Financial Report',
          color: Colors.white,
          size: 20,
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 5,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<Transaction> box, _) {
          final transaction = box.values.toList();
          if (transaction.isEmpty) {
            return const Center(
              child: AppText(name: "No transactions yet", size: 18),
            );
          }

          final totalIncome = transaction
              .where((t) => t.type == 'Income')
              .fold<double>(0, (sum, t) => sum + t.amount);
          final totalExpense = transaction
              .where((t) => t.type == 'Expense')
              .fold<double>(0, (sum, t) => sum + t.amount);
          final balance = totalIncome - totalExpense;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  elevation: 4,
                  color: Colors.deepPurple.shade50,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            const AppText(
                                name: "Income", fontWeight: FontWeight.bold),
                            const SizedBox(height: 4),
                            AppText(
                              name: "₹$totalIncome",
                              color: Colors.green,
                              fontWeight: FontWeight.bold,
                              size: 16,
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const AppText(
                                name: "Expense", fontWeight: FontWeight.bold),
                            const SizedBox(height: 4),
                            AppText(
                              name: "₹$totalExpense",
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              size: 16,
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            const AppText(
                                name: "Balance", fontWeight: FontWeight.bold),
                            const SizedBox(height: 4),
                            AppText(
                              name: "₹$balance",
                              color: balance >= 0 ? Colors.green : Colors.red,
                              fontWeight: FontWeight.bold,
                              size: 16,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: MangoBarChart(transaction: transaction),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
