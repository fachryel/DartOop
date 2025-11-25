//Named Opsional

class Expense {
  String description;
  double amount;
  String category;
  DateTime date;
  String? notes;
  bool isPaid;

  // Named parameter opsional dalam kurung kurawal
  Expense({
    required this.description,
    required this.amount,
    required this.category,
    DateTime? date,
    this.notes,
    this.isPaid = false,  // Nilai default
  }) : date = date ?? DateTime.now();
}

void main() {
  // Bisa memberikan parameter dalam urutan apa pun
  var expense1 = Expense(
    amount: 45.00,
    description: 'Makan malam',
    category: 'Makanan',
    notes: 'Makan malam ulang tahun',
    isPaid: true,
  );

  // Bisa skip parameter opsional
  var expense2 = Expense(
    description: 'Kopi',
    amount: 4.50,
    category: 'Makanan',
  );

  // Bisa memberikan date jika diperlukan
  var expense3 = Expense(
    description: 'Sewa',
    amount: 1200.0,
    category: 'Tagihan',
    date: DateTime(2025, 10, 1),
  );

  print(expense1.description);
  print(expense2.description);
  print(expense3.description);
}
