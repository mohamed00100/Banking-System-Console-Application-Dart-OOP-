abstract class Account {
  final String accountNumber;
  double _balance;
  Account(this._balance, this.accountNumber);
  double get balance => _balance;
  void deposit(double amount);
  void withdraw(double amount);
  void updateBalance(double amount) {
    _balance += amount;
  }
}
