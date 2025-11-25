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
class TravelExpense extends Expense {
  String destination;
  int tripDuration;

  TravelExpense({
    required String description,
    required double amount,
    required this.destination,
    required this.tripDuration,
    DateTime? date,
  }) : super(
    description: description,
    amount: amount,
    category: 'Perjalanan',
    date: date ?? DateTime.now(),
  );

  double getDailyCost() {
    if (tripDuration == 0) return amount;
    return amount / tripDuration;
  }

  bool isInternational() {
    // Cek sederhana - bisa diperbaiki dengan list negara
    return destination.contains('Jepang') ||
           destination.contains('Singapura') ||
           destination.contains('Malaysia') ||
           destination.contains('Korea');
  }

  @override
  void printDetails() {
    print('✈️ PENGELUARAN PERJALANAN');
    super.printDetails();
    print('   Destinasi: $destination');
    print('   Durasi: $tripDuration hari');
    print('   Biaya harian: Rp ${getDailyCost().toStringAsFixed(2)}');
    print('   Internasional: ${isInternational() ? "Ya 🌍" : "Tidak 🏠"}');
  }
}

void main() {
  var trip = TravelExpense(
    description: 'Liburan Tokyo',
    amount: 25000000.0,
    destination: 'Tokyo, Jepang',
    tripDuration: 7,
  );

  trip.printDetails();
}
