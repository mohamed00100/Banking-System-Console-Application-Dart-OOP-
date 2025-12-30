// exceptions.dart

// Exception for insufficient funds
class InsufficientFundsException implements Exception {
  final String message;
  InsufficientFundsException([this.message = "Insufficient funds"]);

  @override
  String toString() => "InsufficientFundsException: $message";
}

// Exception for overdraft limit exceeded
class OverdraftLimitExceededException implements Exception {
  final String message;
  OverdraftLimitExceededException([this.message = "Overdraft limit exceeded"]);

  @override
  String toString() => "OverdraftLimitExceededException: $message";
}

// Exception for invalid amount
class InvalidAmountException implements Exception {
  final String message;
  InvalidAmountException([this.message = "Invalid amount"]);

  @override
  String toString() => "InvalidAmountException: $message";
}
