import '../models/account.dart';
import '../models/transaction.dart';

class TransactionService {
  final List<Transaction> _transactions = [];
  List<Transaction> get transactions => List.unmodifiable(_transactions);

  void deposit(Account account, double amount) {
    account.deposit(amount); // يحدث التغيير الفعلي في الرصيد
    _transactions.add(Transaction("Deposit", account.accountNumber, amount));
  }

  void withdraw(Account account, double amount) {
    account.withdraw(amount); // سيطرح استثناء إذا لم يكفي الرصيد
    _transactions.add(Transaction(account.accountNumber, "Withdrawal", amount));
  }

  void transfer(Account from, Account to, double amount) {
    from.withdraw(amount); // سيطرح استثناء إذا لم يكفي الرصيد
    to.deposit(amount);
    _transactions.add(
      Transaction(from.accountNumber, to.accountNumber, amount),
    );
  }
}
