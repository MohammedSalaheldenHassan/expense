import 'package:expense/model/transaction_model.dart';
import 'package:flutter/material.dart';

class NewTransaction extends StatefulWidget {
  final Function(Transaction) onAdd;

  const NewTransaction({super.key, required this.onAdd});

  @override
  State<NewTransaction> createState() => _NewTransactionState();
}

class _NewTransactionState extends State<NewTransaction> {
  final titleController = TextEditingController();
  final amountController = TextEditingController();

  DateTime? selectedDate;

  String formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, "0")}-${date.day.toString().padLeft(2, "0")}";
  }

  Future<void> pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked == null) return;

    setState(() {
      selectedDate = picked;
    });
  }

  void submit() {
    if (titleController.text.trim().isEmpty ||
        amountController.text.trim().isEmpty ||
        selectedDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    final transaction = Transaction(
      title: titleController.text.trim(),
      amount: double.parse(amountController.text),
      date: formatDate(selectedDate!),
    );

    widget.onAdd(transaction);

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 15,
        right: 15,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Amount"),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: Text(
                    selectedDate == null
                        ? "No Date Chosen"
                        : formatDate(selectedDate!),
                  ),
                ),
                TextButton(
                  onPressed: pickDate,
                  child: const Text("Choose Date"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: submit,
                child: const Text("Add Transaction"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
