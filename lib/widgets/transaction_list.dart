import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:transactionproject/models/transaction.dart';
import 'package:transactionproject/screen/add_transaction_sceen.dart';

import 'package:transactionproject/widgets/apptext.dart';

class TransactionList extends StatelessWidget {
  final List<Transaction> transaction;
  TransactionList({super.key, required this.transaction});
  final box = Hive.box<Transaction>('transactions');

  Future<void> confirmAndDelete(BuildContext context, int index) async {
    final confirmed = await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const AppText(name: "Delete Transaction"),
        content: const AppText(
          name: "Are you sure you want to delete this transaction?",
          fontWeight: FontWeight.w400,
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const AppText(
                name: 'Cancel',
              )),
          TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: const AppText(
                name: 'Delete',
                color: Colors.red,
              )),
        ],
      ),
    );

    if (confirmed == true) {
      await box.deleteAt(index);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: AppText(name: "Transaction deleted")),
      );
    }
  }

  Future<void> updateTransaction(BuildContext context, int index) async {
    final edit = box.getAt(index);

    final updated = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(
        builder: (context) => AddTransactionScreen(transaction: edit),
      ),
    );

    if (updated != null) {
      await box.putAt(index, updated);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (transaction.isEmpty) {
      return const Center(
        child: AppText(name: "No Transactions yet"),
      );
    }

    return ListView.builder(
      itemCount: transaction.length,
      itemBuilder: (context, index) {
        final txn = transaction[index];

        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: txn.type == "Income" ? Colors.green : Colors.red,
              child: Icon(
                txn.type == "Income"
                    ? Icons.arrow_downward
                    : Icons.arrow_upward,
                color: Colors.white,
              ),
            ),
            title: AppText(
              name: txn.title,
              fontWeight: FontWeight.bold,
            ),
            subtitle: Text(DateFormat.yMMMd().format(txn.date)),
            trailing: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                AppText(
                  name: "₹${txn.amount}",
                  fontWeight: FontWeight.bold,
                  color: txn.type == "Income" ? Colors.green : Colors.red,
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_horiz),
                  onSelected: (value) {
                    if (value == 'edit') {
                      updateTransaction(context, index);
                    } else if (value == 'delete') {
                      confirmAndDelete(context, index);
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit, color: Colors.blue),
                          SizedBox(width: 8),
                          AppText(name: 'Edit'),
                        ],
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete, color: Colors.red),
                          SizedBox(width: 8),
                          AppText(name: "Delete"),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
