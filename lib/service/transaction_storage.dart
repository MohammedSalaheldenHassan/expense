import 'dart:convert';

import 'package:expense/model/transaction_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TransactionStorage {
  static const String key = "transactions";
  Future<void> save(List<Transaction> transactions) async {
    final prefs = await SharedPreferences.getInstance();
    final data = transactions
        .map((transaction) => transaction.toJson())
        .toList();
    await prefs.setString(key, jsonEncode(data));
  }

  Future<List<Transaction>> load() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(key);
    if (jsonString == null) {
      return [];
    }
    final List decoded = jsonDecode(jsonString);
    return decoded.map((e) => Transaction.fromJson(e)).toList();
  }
}
