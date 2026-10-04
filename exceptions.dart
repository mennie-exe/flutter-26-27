class InsufficientFundsException implements Exception {
  final double amount;
  InsufficientFundsException(this.amount);
 
  @override
  String toString() => '$amount \$ left to proceed';
}
 
void withdraw(double amount, double balance) {
  if (amount > balance) {
    throw InsufficientFundsException(amount - balance);
  }
}
 
void main() {
  try {
    withdraw(100, 50);
  } on UnsupportedError{
    print('Cannot divide by zero!');
  } on InsufficientFundsException catch (e) {
    print('Format error: ${e.toString()}');
  } catch (e, stackTrace) {
    print('Unknown error: $e');
    print(stackTrace);
  } finally {
    print('This always runs');
  }
}




 
