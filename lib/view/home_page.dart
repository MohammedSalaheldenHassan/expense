import 'package:expense/model/transaction_model.dart';
import 'package:expense/service/transaction_storage.dart';
import 'package:expense/widgets/transaction_list.dart';
import 'package:flutter/material.dart';

import '../widgets/new_transaction.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TransactionStorage storage = TransactionStorage();

  List<Transaction> transactions = [];

  @override
  void initState() {
    super.initState();
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    final data = await storage.load();

    setState(() {
      transactions = data;
    });
  }

  Future<void> saveTransactions() async {
    await storage.save(transactions);
  }

  Future<void> addTransaction(Transaction transaction) async {
    setState(() {
      transactions.add(transaction);
    });

    await saveTransactions();
  }

  Future<void> deleteTransaction(int index) async {
    setState(() {
      transactions.removeAt(index);
    });

    await saveTransactions();
  }

  void openBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: NewTransaction(onAdd: addTransaction),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expense Tracker"),
        actions: [
          IconButton(onPressed: openBottomSheet, icon: const Icon(Icons.add)),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: openBottomSheet,
        child: const Icon(Icons.add),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      body: transactions.isEmpty
          ? const Center(
              child: Text(
                "No Transactions Yet",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            )
          : TransactionList(
              transactions: transactions,
              onDelete: deleteTransaction,
            ),
    );
  }
}
