// Class induk (yang sudah kita punya)
class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  // Named constructor
  Expense.quick({
    required String description,
    required double amount,
    required String category,
  }) : this(
    description: description,
    amount: amount,
    category: category,
    date: DateTime.now(),
  );

  void printDetails() {
    print('$description: Rp ${amount.toStringAsFixed(2)} [$category]');
  }

  bool isMajorExpense() => amount > 100;
}

// Class anak - extends Expense
class RecurringExpense extends Expense {
  String frequency;  // Properti baru!

  // Constructor
  RecurringExpense({
    required String description,
    required double amount,
    required String category,
    required this.frequency,
  }) : super(
    description: description,
    amount: amount,
    category: category,
    date: DateTime.now(),
  );

  // Method baru khusus untuk RecurringExpense
  double yearlyTotal() {
    if (frequency == 'bulanan') return amount * 12;
    if (frequency == 'mingguan') return amount * 52;
    if (frequency == 'harian') return amount * 365;
    return amount;  // tahunan
  }
}

void main() {
  var netflix = RecurringExpense(
    description: 'Netflix',
    amount: 15.99,
    category: 'Hiburan',
    frequency: 'bulanan',
  );

  // Bisa pakai method dari class induk
  netflix.printDetails();
  print('Pengeluaran besar? ${netflix.isMajorExpense()}');

  // Bisa pakai method dari class anak
  print('Biaya tahunan: Rp ${netflix.yearlyTotal().toStringAsFixed(2)}');
}
