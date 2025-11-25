abstract class PaymentMethod {
  String get name;
  void processPayment(double amount);

  void showReceipt(double amount) {
    print('📄 Struk: $name - \$${amount.toStringAsFixed(2)} ✅');
  }
}

class CreditCard extends PaymentMethod {
  final String cardNumber;
  final String cardHolder;

  CreditCard({
    required this.cardNumber,
    required this.cardHolder,
  });

  @override
  String get name => 'Kartu Kredit';

  @override
  void processPayment(double amount) {
    print('💳 Mendebet \$${amount.toStringAsFixed(2)} ke kartu $cardHolder');
    print('   Kartu: ****${cardNumber.substring(cardNumber.length - 4)}');
    showReceipt(amount);
  }
}

class Cash extends PaymentMethod {
  @override
  String get name => 'Tunai';

  @override
  void processPayment(double amount) {
    print('💵 Menerima \$${amount.toStringAsFixed(2)} tunai');
    showReceipt(amount);
  }
}

class DigitalWallet extends PaymentMethod {
  final String walletName;
  final String email;

  DigitalWallet({
    required this.walletName,
    required this.email,
  });

  @override
  String get name => 'Dompet Digital ($walletName)';

  @override
  void processPayment(double amount) {
    print('📱 Mengirim permintaan pembayaran ke $email');
    print('   Via: $walletName');
    showReceipt(amount);
  }
}

// Class Expense yang diperbarui
class Expense {
  final String description;
  final double amount;
  final String category;
  final DateTime date;
  PaymentMethod? paymentMethod;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    DateTime? date,
  }) : date = date ?? DateTime.now();

  void payWith(PaymentMethod method) {
    paymentMethod = method;
    print('\\nMemproses pembayaran untuk: $description (\$${amount.toStringAsFixed(2)})');
    method.processPayment(amount);
  }

  void printDetails() {
    String payment = paymentMethod != null
        ? 'Dibayar dengan: ${paymentMethod!.name}'
        : 'Belum dibayar';
    print('$description: \$${amount.toStringAsFixed(2)} [$category]');
    print(payment);
  }
}

void main() {
  var rent = Expense(
    description: 'Sewa bulanan',
    amount: 1200.0,
    category: 'Tagihan',
  );
  var coffee = Expense(
    description: 'Kopi',
    amount: 4.50,
    category: 'Makanan',
  );
  var laptop = Expense(
    description: 'Laptop baru',
    amount: 899.99,
    category: 'Elektronik',
  );

  // Bayar dengan metode berbeda
  rent.payWith(CreditCard(
    cardNumber: '4532123456789012',
    cardHolder: 'John Doe',
  ));
  coffee.payWith(Cash());
  laptop.payWith(DigitalWallet(
    walletName: 'PayPal',
    email: 'john@example.com',
  ));

  print('\\n' + '═' * 40);
  print('RINGKASAN PENGELUARAN');
  print('═' * 40);
  rent.printDetails();
  print('');
  coffee.printDetails();
  print('');
  laptop.printDetails();
}
