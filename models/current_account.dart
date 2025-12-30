import 'account.dart';

class CurrentAccount extends Account {
  final double overdraftLimit;
  CurrentAccount(super.balance, super.accountNumber, this.overdraftLimit);

  @override
  void deposit(double amount) {
    updateBalance(amount);
  }

  @override
  void withdraw(double amount) {
    if (balance + overdraftLimit < amount) {
      throw Exception("Overdraft limit exceeded");
    }
    updateBalance(-amount);
  }
}
