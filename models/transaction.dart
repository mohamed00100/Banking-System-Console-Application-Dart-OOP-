class Transaction {
  final String from;
  final String to;
  final double amount;
  final DateTime date;

  Transaction(this.from, this.to, this.amount) : date = DateTime.now();
}
