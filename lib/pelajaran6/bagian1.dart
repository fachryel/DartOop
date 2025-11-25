class Expense {
  String description;
  double amount;
  String category;
  DateTime date;
  String? notes;
  bool isPaid;
  String paymentMethod;

  // Constructor utama - kontrol penuh
  Expense({
    required this.description,
    required this.amount,
    required this.category,
    DateTime? date,
    this.notes,
    this.isPaid = false,
    this.paymentMethod = 'Tunai',
  }) : date = date ?? DateTime.now();

  // Expense harian cepat, named positional
Expense.quick({
  required this.description,
  required this.amount,
  required this.category,
}) : date = DateTime.now(),
     notes = null,
     isPaid = false,
     paymentMethod = 'Tunai';

  // Tagihan bulanan berulang
  Expense.monthlyBill(
    this.description,
    this.amount, {
    this.paymentMethod = 'Auto-bayar',
  }) : category = 'Tagihan',
       date = DateTime.now(),
       notes = 'Berulang bulanan',
       isPaid = true;

  // Pembelian kartu kredit
  Expense.creditCard(
    this.description,
    this.amount,
    this.category, {
    this.notes,
  }) : date = DateTime.now(),
       isPaid = false,
       paymentMethod = 'Kartu Kredit';

  // Pembelian tunai (sudah lunas)
  Expense.cash(
    this.description,
    this.amount,
    this.category, {
    this.notes,
  }) : date = DateTime.now(),
       isPaid = true,
       paymentMethod = 'Tunai';

  // Expense kemarin (untuk saat kamu lupa mencatat)
  Expense.yesterday(
    this.description,
    this.amount,
    this.category,
  ) : date = DateTime.now().subtract(Duration(days: 1)),
      notes = 'Dicatat terlambat',
      isPaid = true,
      paymentMethod = 'Tunai';

  void printDetails() {
    String paid = isPaid ? '✅ Lunas' : '❌ Belum lunas';
    String noteText = notes != null ? '\n   Catatan: $notes' : '';
    print('─────────────────────────────');
    print('$description');
    print('Jumlah: \$${amount.toStringAsFixed(2)}');
    print('Kategori: $category');
    print('Tanggal: ${date.toString().split(' ')[0]}');
    print('Pembayaran: $paymentMethod');
    print('Status: $paid$noteText');
  }

  bool isMajorExpense() => amount > 100;

  String getSummary() {
    String emoji = isMajorExpense() ? '🔴' : '🟢';
    return '$emoji \$${amount.toStringAsFixed(2)} - $description [$category]';
  }
}


void main() {
  // Membuat list expenses
  List<Expense> expenses = [];

  // Menambah expenses
  expenses.add(Expense.quick(description: 'Coffee', amount: 4.50, category: 'Food'));
  expenses.add(Expense.quick(description: 'Lunch', amount: 12.75, category: 'Food'));
  expenses.add(Expense.quick(description: 'Gas', amount: 45.00, category: 'Transport'));

  // Mengakses expenses
  print('Expense pertama: ${expenses[0].description}');
  print('Total jumlah: ${expenses.length}');

  // Loop semua expenses
  print('\nSemua expenses:');
  for (var expense in expenses) {
    print(expense.getSummary());
  }

  // Menghapus expense
  expenses.removeAt(1);  // Hapus lunch
  print('\nSetelah hapus lunch: ${expenses.length} expenses');
}
