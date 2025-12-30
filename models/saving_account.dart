import 'account.dart';

class SavingAccount extends Account {
  SavingAccount(super.balance, super.accountNumber);

  @override
  void deposit(double amount) {
    updateBalance(amount); // هذا يجب أن يضيف الرصيد
  }

  @override
  void withdraw(double amount) {
    if (amount > balance) {
      throw Exception("Insufficient balance");
    }
    updateBalance(-amount);
  }
}
