//positional optional

class Expense {
  String description;
  double amount;
  String category;
  DateTime date;
  String? notes;  // Nullable - bisa null

  // Parameter posisional opsional dalam kurung siku
  Expense(this.description, this.amount, this.category, [DateTime? date, this.notes])
    : date = date ?? DateTime.now();  // Gunakan date yang diberikan ATAU tanggal sekarang
}

void main() {
  // Dengan date dan notes
  var expense1 = Expense('Laptop', 899.99, 'Elektronik', DateTime(2025, 10, 5), 'Laptop kerja');

  // Tanpa date (menggunakan hari ini)
  var expense2 = Expense('Kopi', 4.50, 'Makanan');

  // Dengan date tapi tanpa notes
  var expense3 = Expense('Makan malam', 45.00, 'Makanan', DateTime(2025, 10, 8));

  print(expense1.description);
  print(expense2.description);
  print(expense3.description);
}
