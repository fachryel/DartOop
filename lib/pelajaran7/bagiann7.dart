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
  // Ketiga tipe dalam satu list!
  List<Expense> expenses = [
    Expense(
      description: 'Kopi',
      amount: 4.50,
      category: 'Makanan',
      date: DateTime.now(),
    ),
    RecurringExpense(
      description: 'Spotify',
      amount: 9.99,
      category: 'Hiburan',
      frequency: 'bulanan',
    ),
    OneTimeExpense(
      description: 'Konser',
      amount: 85.0,
      category: 'Hiburan',
      date: DateTime.now(),
      occasion: 'hiburan',
    ),
  ];

  // Pemanggilan method yang sama, perilaku berbeda!
  for (var expense in expenses) {
    expense.printDetails();  // Setiap tipe print berbeda
    print('');
  }

  // Bisa cek tipe dan pakai fitur spesifik
  for (var expense in expenses) {
    if (expense is RecurringExpense) {
      print('${expense.description} biaya Rp ${expense.yearlyTotal().toStringAsFixed(2)}/tahun');
    }

    if (expense is OneTimeExpense) {
      print('${expense.description} untuk: ${expense.occasion}');
    }
  }
}
