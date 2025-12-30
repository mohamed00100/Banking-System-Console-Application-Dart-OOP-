import 'account.dart';

class Customer {
  final String id;
  final String name;
  final List<Account> accounts = [];

  Customer(this.id, this.name);

  void addAccount(Account account) {
    accounts.add(account);
  }
}
