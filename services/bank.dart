import '../models/customer.dart';
import '../models/account.dart';

class Bank {
  final List<Customer> customers = [];

  void addCustomer(Customer customer) {
    customers.add(customer);
  }

  void transfer(Account from, Account to, double amount) {
    from.withdraw(amount);
    to.deposit(amount);
  }
}
