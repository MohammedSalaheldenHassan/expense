class Transaction {
  final String title;
  final double amount;
  final String date;

  Transaction({required this.title, required this.amount, required this.date});

  Map<String, dynamic> toJson() {
    return {"title": title, "amount": amount, "date": date};
  }

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      title: json["title"],
      amount: (json["amount"] as num).toDouble(),
      date: json["date"],
    );
  }
}
