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

  String getSummary() => '$description: Rp ${amount.toStringAsFixed(2)}';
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

  @override
  void printDetails() {
    print('🔄 BERULANG ($frequency)');
    super.printDetails();
    print('   Total tahunan: Rp ${yearlyTotal().toStringAsFixed(2)}');
  }

  double yearlyTotal() {
    if (frequency == 'bulanan') return amount * 12;
    if (frequency == 'mingguan') return amount * 52;
    if (frequency == 'harian') return amount * 365;
    return amount;
  }
}

class OneTimeExpense extends Expense {
  String occasion;  // 'ulang_tahun', 'darurat', 'liburan', dll.

  OneTimeExpense({
    required String description,
    required double amount,
    required String category,
    required DateTime date,
    required this.occasion,
  }) : super(
    description: description,
    amount: amount,
    category: category,
    date: date,
  );

  @override
  void printDetails() {
    print('🎯 SEKALI PAKAI ($occasion)');
    super.printDetails();
  }

  bool isSpecialOccasion() {
    return occasion == 'ulang_tahun' ||
           occasion == 'anniversary' ||
           occasion == 'hari_raya';
  }
}

void main() {
  var expenses = [
    Expense(
      description: 'Kopi',
      amount: 4.50,
      category: 'Makanan',
      date: DateTime.now(),
    ),
    RecurringExpense(
      description: 'Netflix',
      amount: 15.99,
      category: 'Hiburan',
      frequency: 'bulanan',
    ),
    OneTimeExpense(
      description: 'Kado ulang tahun',
      amount: 75.0,
      category: 'Hadiah',
      date: DateTime.now(),
      occasion: 'ulang_tahun',
    ),
    RecurringExpense(
      description: 'Gym',
      amount: 45.0,
      category: 'Kesehatan',
      frequency: 'bulanan',
    ),
    OneTimeExpense(
      description: 'Servis mobil',
      amount: 350.0,
      category: 'Transport',
      date: DateTime.now(),
      occasion: 'darurat',
    ),
  ];

  print('SEMUA PENGELUARAN:\n');
  for (var expense in expenses) {
    expense.printDetails();
    print('');
  }
}
