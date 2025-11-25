// Abstract payment method
abstract class PaymentMethod {
  String get name;
  String get icon;

  void processPayment(double amount);

  bool validate() {
    return true;  // Implementasi default
  }

  void showReceipt(double amount) {
    print('\n${"─" * 35}');
    print('$icon STRUK');
    print('${"─" * 35}');
    print('Metode Pembayaran: $name');
    print('Jumlah: \$${amount.toStringAsFixed(2)}');
    print('Status: ✅ Sukses');
    print('Tanggal: ${DateTime.now().toString().split('.')[0]}');
    print('${"─" * 35}\n');
  }
}



abstract class Refundable {
  bool canRefund();
  void processRefund(double amount);
}


class CreditCard extends PaymentMethod implements Refundable {
  final String cardNumber;
  final String cardHolder;
  final List<double> transactions = [];

  CreditCard({
    required this.cardNumber,
    required this.cardHolder,
  });

  @override
  String get name => 'Kartu Kredit';

  @override
  String get icon => '💳';

  @override
  void processPayment(double amount) {
    transactions.add(amount);
    print('$icon Mendebet \$${amount.toStringAsFixed(2)}');
    showReceipt(amount);
  }

  @override
  bool canRefund() {
    return transactions.isNotEmpty;
  }

  @override
  void processRefund(double amount) {
    if (!canRefund()) {
      print('❌ Tidak ada transaksi untuk direfund');
      return;
    }

    print('🔄 Memproses refund \$${amount.toStringAsFixed(2)}');
    print('   Refund akan muncul dalam 3-5 hari kerja');
    transactions.add(-amount);  // Negatif untuk refund
  }
}


class DebitCard extends PaymentMethod {
  final String cardNumber;
  final String pin;
  double balance;

  DebitCard({
    required this.cardNumber,
    required this.pin,
    required this.balance,
  });

  @override
  String get name => 'Kartu Debit';

  @override
  String get icon => '💳';

  @override
  bool validate() {
    return pin.length == 4 && balance > 0;
  }

  @override
  void processPayment(double amount) {
    if (!validate()) {
      print('❌ PIN tidak valid atau saldo tidak cukup');
      return;
    }

    if (balance < amount) {
      print('❌ Saldo tidak cukup. Saldo: \$${balance.toStringAsFixed(2)}');
      return;
    }

    balance -= amount;
    print('$icon Memproses pembayaran kartu debit...');
    print('Kartu: ****${cardNumber.substring(12)}');
    print('Saldo baru: \$${balance.toStringAsFixed(2)}');
    showReceipt(amount);
  }
}

// Tunai tidak implementasi Refundable - tidak bisa refund tunai!
class Cash extends PaymentMethod implements Refundable {
  @override
  String get name => 'Tunai';

  @override
  String get icon => '💵';

  @override
  bool canRefund() => true;

  @override
  void processRefund(double amount) {
    print('🔄 Refund tunai sebesar \$${amount.toStringAsFixed(2)}');
    print('💵 Silakan ambil uang tunai Anda.');
  }

  @override
  void processPayment(double amount) {
    print('$icon Pembayaran tunai: \$${amount.toStringAsFixed(2)}');
    showReceipt(amount);
  }
}

class DigitalWallet extends PaymentMethod {
  final String walletName;
  final String email;
  final String password;

  DigitalWallet({
    required this.walletName,
    required this.email,
    required this.password,
  });

  @override
  String get name => walletName;

  @override
  String get icon => '📱';

  @override
  bool validate() {
    return email.contains('@') && password.length >= 6;
  }

  @override
  void processPayment(double amount) {
    if (!validate()) {
      print('❌ Kredensial tidak valid');
      return;
    }

    print('$icon Menghubungkan ke $walletName...');
    print('Akun: $email');
    print('Mengotorisasi pembayaran...');
    showReceipt(amount);
  }
}

class BankTransfer extends PaymentMethod {
  final String accountNumber;
  final String bankName;
  final String routingNumber;

  BankTransfer({
    required this.accountNumber,
    required this.bankName,
    required this.routingNumber,
  });

  @override
  String get name => 'Transfer Bank';

  @override
  String get icon => '🏦';

  @override
  void processPayment(double amount) {
    print('$icon Memulai transfer bank...');
    print('Bank: $bankName');
    print('Rekening: ****${accountNumber.substring(accountNumber.length - 4)}');
    print('Kode routing: $routingNumber');
    print('⏳ Transfer tertunda (1-3 hari kerja)');
    showReceipt(amount);
  }
}

// Expense yang ditingkatkan dengan pembayaran
class Expense {
  final String description;
  final double amount;
  final String category;
  final DateTime date;
  PaymentMethod? paymentMethod;
  bool isPaid;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    DateTime? date,
  }) : date = date ?? DateTime.now(),
       isPaid = false;

  void payWith(PaymentMethod method) {
    print('\n${"═" * 40}');
    print('MEMPROSES PEMBAYARAN');
    print('${"═" * 40}');
    print('Pengeluaran: $description');
    print('Jumlah: \$${amount.toStringAsFixed(2)}');
    print('Kategori: $category');
    print('');

    method.processPayment(amount);
    paymentMethod = method;
    isPaid = true;
  }

  void printDetails() {
    String status = isPaid ? '✅ Dibayar' : '❌ Belum dibayar';
    String payment = paymentMethod != null
        ? '${paymentMethod!.icon} ${paymentMethod!.name}'
        : 'Tidak ada metode pembayaran';

    print('$description: \$${amount.toStringAsFixed(2)} [$category]');
    print('Status: $status | Pembayaran: $payment');
  }
}

void main() {
  var card = CreditCard(
    cardNumber: '4532123456789012',
    cardHolder: 'John Doe',
  );
  var cash = Cash();

  card.processPayment(100.0);

  // Bisa refund kartu kredit
  if (card is Refundable) {
    card.processRefund(50.0);
  }

  cash.processPayment(50.0);

  // Tidak bisa refund tunai
  if (cash is Refundable) {
    cash.processRefund(25.0);
  } else {
    print('❌ Pembayaran tunai tidak dapat direfund');
  }
}
