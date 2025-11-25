// Abstract class - tidak bisa diinstansiasi langsung
abstract class PaymentMethod {
  String get name;  // Abstract getter

  // Abstract method - tanpa implementasi
  void processPayment(double amount);

  // Concrete method - ada implementasinya
  void showReceipt(double amount) {
    print('\\n📄 STRUK');
    print('Metode pembayaran: $name');
    print('Jumlah: \$${amount.toStringAsFixed(2)}');
    print('✅ Pembayaran berhasil\\n');
  }
}

// Concrete class - implementasi semua abstract member
class CreditCard extends PaymentMethod {
  final String cardNumber;

  CreditCard({required this.cardNumber});

  @override
  String get name => 'Kartu Kredit';

  @override
  void processPayment(double amount) {
    print('💳 Memproses pembayaran kartu kredit...');
    print('Kartu: ****${cardNumber.substring(cardNumber.length - 4)}');
    showReceipt(amount);
  }
}

class Cash extends PaymentMethod {
  @override
  String get name => 'Tunai';

  @override
  void processPayment(double amount) {
    print('💵 Memproses pembayaran tunai \$${amount.toStringAsFixed(2)}');
    showReceipt(amount);
  }
}

void main() {
  // Tidak bisa lakukan ini - abstract class!
  // var payment = PaymentMethod();  // ❌ Error!

  // Harus menggunakan implementasi konkret
  var creditCard = CreditCard(cardNumber: '4532123456789012');
  var cash = Cash();

  creditCard.processPayment(50.0);
  cash.processPayment(25.0);
}
