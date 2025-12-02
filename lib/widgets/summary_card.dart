import 'package:flutter/material.dart';
import 'package:transactionproject/widgets/apptext.dart';
import '../models/transaction.dart';

class SummaryCard extends StatelessWidget {
  final List<Transaction> transactions;
  const SummaryCard({super.key, required this.transactions});

  @override
  Widget build(BuildContext context) {
    final income = transactions
        .where((e) => e.type == 'Income')
        .fold<double>(0, (sum, t) => sum + t.amount);

    final expense = transactions
        .where((e) => e.type == 'Expense')
        .fold<double>(0, (sum, t) => sum + t.amount);

    final balance = income - expense;

    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
        child: Column(
          children: [
            Text("Balance", style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            AppText(
              name: "₹$balance",
              fontWeight: FontWeight.bold,
              color: balance >= 0 ? Colors.green : Colors.red,
            ),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    const AppText(name: 'Income'),
                    AppText(
                      name: "+ ₹$income",
                      color: Colors.green,
                    )
                  ],
                ),
                Column(
                  children: [
                    const AppText(name: 'Expense'),
                    AppText(
                      name: "- ₹$expense",
                      color: Colors.red,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
