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

class SubscriptionExpense extends RecurringExpense {
  String provider;
  String plan;
  DateTime startDate;
  DateTime? endDate;

  SubscriptionExpense({
    required String description,
    required double amount,
    required this.provider,
    required this.plan,
    required this.startDate,
    this.endDate,
  }) : super(
    description: description,
    amount: amount,
    category: 'Langganan',
    frequency: 'bulanan',
  );

  bool isActive() {
    DateTime now = DateTime.now();
    if (endDate == null) return true;  // Tidak ada end date = aktif
    return now.isBefore(endDate!);
  }

  int getRemainingMonths() {
    if (endDate == null) return -1;  // Unlimited
    DateTime now = DateTime.now();
    if (now.isAfter(endDate!)) return 0;

    int months = (endDate!.year - now.year) * 12 +
                 (endDate!.month - now.month);
    return months;
  }

  double getTotalCost() {
    if (endDate == null) {
      // Jika tidak ada end date, hitung untuk 1 tahun
      return yearlyTotal();
    }

    int months = (endDate!.year - startDate.year) * 12 +
                 (endDate!.month - startDate.month);
    return amount * months;
  }

  @override
  void printDetails() {
    print('📱 LANGGANAN');
    print('$description ($provider - $plan)');
    print('Biaya: Rp ${amount.toStringAsFixed(2)}/bulan');
    print('Mulai: ${startDate.toString().split(' ')[0]}');

    if (endDate != null) {
      print('Berakhir: ${endDate.toString().split(' ')[0]}');
      print('Sisa: ${getRemainingMonths()} bulan');
    } else {
      print('Berakhir: Tidak pernah (berkelanjutan)');
    }

    print('Status: ${isActive() ? "Aktif ✅" : "Expired ❌"}');
    print('Total biaya: Rp ${getTotalCost().toStringAsFixed(2)}');
  }
}


// Bisa gunakan class apapun sebagai interface
abstract class Printable {
  void printDocument();
  String getDocumentName();
}

abstract class Saveable {
  void save();
  void load();
}

// Implementasi multiple interface
class Report implements Printable, Saveable {
  final String title;
  final String content;

  Report({
    required this.title,
    required this.content,
  });

  @override
  void printDocument() {
    print('🖨️ Mencetak: $title');
    print(content);
  }

  @override
  String getDocumentName() {
    return title;
  }

  @override
  void save() {
    print('💾 Menyimpan laporan: $title');
  }

  @override
  void load() {
    print('📂 Memuat laporan: $title');
  }
}
abstract class Taxable {
  double calculateTax(double taxRate);
}

abstract class Discountable {
  double applyDiscount(double discountPercent);
}

// Bisa implementasi multiple interface
class PurchaseExpense extends Expense implements Taxable, Discountable {
  PurchaseExpense({
    required String description,
    required double amount,
    required String category,
    required DateTime date,
  }) : super(
    description: description,
    amount: amount,
    category: category,
    date: date,
  );

  @override
  double calculateTax(double taxRate) {
    return amount * taxRate;
  }

  @override
  double applyDiscount(double discountPercent) {
    return amount * (1 - discountPercent / 100);
  }

  double getTotalWithTax(double taxRate) {
    return amount + calculateTax(taxRate);
  }
}

void main() {
  var purchase = PurchaseExpense(
    description: 'Laptop',
    amount: 1000.0,
    category: 'Elektronik',
    date: DateTime(2025, 10, 5),
  );

  print('Original: \$${purchase.amount}');
  print('Pajak (10%): \$${purchase.calculateTax(0.10).toStringAsFixed(2)}');
  print('Total dengan pajak: \$${purchase.getTotalWithTax(0.10).toStringAsFixed(2)}');
  print('Dengan diskon 15%: \$${purchase.applyDiscount(15).toStringAsFixed(2)}');
}

/*
abstract class Expense {
  // Properti bersama
  final String description;
  final double amount;

  Expense({required this.description, required this.amount});

  // Concrete method yang semua expense gunakan
  bool isMajor() => amount > 100;

  // Abstract method yang di-customize turunan
  void printDetails();
}

*/