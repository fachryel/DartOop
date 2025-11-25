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


class BusinessExpense extends Expense {
  String client;
  bool isReimbursable;

  BusinessExpense({
    required String description,
    required double amount,
    required String category,
    required this.client,
    this.isReimbursable = true,
  }) : super(
    description: description,
    amount: amount,
    category: category,
    date: DateTime.now(),
  );

  @override
  void printDetails() {
    print('💼 PENGELUARAN BISNIS');
    super.printDetails();
    print('   Klien: $client');
    print('   Bisa di-reimburse: ${isReimbursable ? "Ya ✅" : "Tidak ❌"}');
  }
}

void main() {
  var expense = BusinessExpense(
    description: 'Makan siang klien',
    amount: 85.0,
    category: 'Makan',
    client: 'PT Acme',
    isReimbursable: true,
  );

  expense.printDetails();
}
