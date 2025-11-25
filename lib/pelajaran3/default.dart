class Expense {
  String description;
  double amount;
  String category;
  DateTime date;
  String currency;
  bool isPaid;

  Expense({
    required this.description,
    required this.amount,
    this.category = 'Lainnya',       // Default: 'Lainnya'
    DateTime? date,
    this.currency = 'USD',           // Default: 'USD'
    this.isPaid = false,             // Default: false
  }) : date = date ?? DateTime.now();

  void printDetails() {
    String paidStatus = isPaid ? '✅ Lunas' : '❌ Belum lunas';
    print('$description: $currency \$${amount.toStringAsFixed(2)} [$category] - $paidStatus');
  }
}

void main() {
  // Menggunakan semua default
  var expense1 = Expense(
    description: 'Pembelian misterius',
    amount: 25.00,
  );

  // Override beberapa default
  var expense2 = Expense(
    description: 'Sewa',
    amount: 1200.0,
    category: 'Tagihan',
    isPaid: true,
  );

  // Override currency
  var expense3 = Expense(
    description: 'Hotel Tokyo',
    amount: 15000,
    currency: 'JPY',
    category: 'Travel',
  );

  expense1.printDetails();
  expense2.printDetails();
  expense3.printDetails();
}
