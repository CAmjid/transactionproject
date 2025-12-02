import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:transactionproject/widgets/apptext.dart';
import 'package:transactionproject/widgets/summary_card.dart';
import 'package:transactionproject/widgets/textfieldcustom.dart';
import '../widgets/transaction_list.dart';
import 'add_transaction_sceen.dart';
import '../models/transaction.dart';

class HomeScreen extends StatefulWidget {
  final Transaction? transaction;
  const HomeScreen({super.key, this.transaction});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String username = 'User';
  final _searchcontroller = TextEditingController();
  final box = Hive.box<Transaction>('transactions');

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    setState(() {
      username = pref.getString('username') ?? 'User';
    });
  }

  List<Transaction> filterTransactions(transaction) {
    String item = _searchcontroller.text.trim();
    if (item.isEmpty) {
      return transaction;
    } else {
      return transaction.where((t) {
        final matchesTitle = t.title.toLowerCase().contains(item.toLowerCase());
        final searchNumber = double.tryParse(item);
        final matchesAmount = searchNumber != null && t.amount == searchNumber;
        return matchesTitle || matchesAmount;
      }).toList();
    }
  }

  Future<void> openAddTransactionScreen() async {
    final newTxn = await Navigator.push<Transaction>(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTransactionScreen(),
      ),
    );

    if (newTxn != null) {
      await box.add(newTxn);
    }
  }

  @override
  Widget build(BuildContext context) {
    String today = DateFormat('EEEE, d MMM').format(DateTime.now());

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 5,
        shadowColor: Colors.black26,
        backgroundColor: Colors.deepPurple,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(25),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              name: 'Hi  $username ',
              fontWeight: FontWeight.bold,
              size: 20,
              color: Colors.white,
            ),
            AppText(
              name: today,
              color: Colors.white70,
              size: 14,
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle, size: 28, color: Colors.white),
            onPressed: openAddTransactionScreen,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, Box<Transaction> box, _) {
          final transactions = box.values.toList();
          final filtered = filterTransactions(transactions);
       
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Textfieldcustom(
                    prefixicon:
                        const Icon(Icons.search, color: Colors.deepPurple),
                    name: 'Search transactions',
                    controller: _searchcontroller,
                    onChanged: (value) => setState(() {}),
                  ),
                ),
              ),
              SummaryCard(transactions: transactions),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TransactionList(transaction: filtered),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
