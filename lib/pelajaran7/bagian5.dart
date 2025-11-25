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

  void printDetails() {
    print('$description: Rp ${amount.toStringAsFixed(2)} [$category]');
  }
}

class RecurringExpense extends Expense {
  String frequency;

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

  // Override method induk
  @override
  void printDetails() {
    print('🔄 BERULANG ($frequency)');
    super.printDetails();  // Panggil versi induk
    print('Tahunan: Rp ${yearlyTotal().toStringAsFixed(2)}');
  }

  double yearlyTotal() {
    if (frequency == 'bulanan') return amount * 12;
    if (frequency == 'mingguan') return amount * 52;
    return amount;
  }
}

void main() {
  var regular = Expense(
    description: 'Kopi',
    amount: 4.50,
    category: 'Makanan',
    date: DateTime.now(),
  );

  var netflix = RecurringExpense(
    description: 'Netflix',
    amount: 15.99,
    category: 'Hiburan',
    frequency: 'bulanan',
  );

  print('Pengeluaran biasa:');
  regular.printDetails();

  print('\nPengeluaran berulang:');
  netflix.printDetails();
}
