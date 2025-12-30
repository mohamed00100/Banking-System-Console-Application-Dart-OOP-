import 'models/current_account.dart';
import 'models/customer.dart';
import 'models/saving_account.dart';
import 'services/bank.dart';
import 'services/transaction_service.dart';

void main() {
  // 1️⃣ إنشاء TransactionService
  TransactionService transactionService = TransactionService();

  // 2️⃣ إنشاء Bank
  Bank bank = Bank();

  // 3️⃣ إنشاء Customers
  Customer customer1 = Customer("C001", "Ahmed");
  Customer customer2 = Customer("C002", "Sara");

  // 4️⃣ إنشاء Accounts
  // var savingAcc = SavingAccount(5000, "SA1001");
  // var currentAcc = CurrentAccount(2000, "CA2001", 1000);
  var savingAcc = SavingAccount(100, 'SA1001');
  var currentAcc = CurrentAccount(200.0, 'CA2001', 500);
  // 5️⃣ إضافة الحسابات للعملاء
  customer1.addAccount(savingAcc);
  customer2.addAccount(currentAcc);

  // 6️⃣ إضافة العملاء للبنك
  bank.addCustomer(customer1);
  bank.addCustomer(customer2);

  // 7️⃣ تجربة العمليات
  try {
    // Deposit
    transactionService.deposit(savingAcc, 2000);

    // Withdraw
    transactionService.withdraw(currentAcc, 500);

    // Transfer
    transactionService.transfer(savingAcc, currentAcc, 1000);
  } catch (e) {
    print("Error: $e");
  }

  // 8️⃣ طباعة الأرصدة النهائية
  print("Final Balance of Ahmed: ${savingAcc.balance}");
  print("Final Balance of Sara: ${currentAcc.balance}");

  // 9️⃣ طباعة Transaction History
  print("\nTransaction History:");
  for (var t in transactionService.transactions) {
    print("${t.date}: ${t.from} -> ${t.to} Amount: ${t.amount}");
  }
}
