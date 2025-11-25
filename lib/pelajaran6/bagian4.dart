
class Expense {
  // Deklarasi field private
  String _description;
  double _amount;
  String _category;
  DateTime _date;
  String? _notes;
  bool _isPaid;
  String _paymentMethod;

  // Constructor utama - kontrol penuh
  // Menginisialisasi field private langsung
  Expense({
    required String description,
    required double amount,
    required String category,
    DateTime? date,
    String? notes,
    bool isPaid = false,
    String paymentMethod = 'Tunai',
  }) : _description = description,
       _amount = amount,
       _category = category,
       _date = date ?? DateTime.now(),
       _notes = notes,
       _isPaid = isPaid,
       _paymentMethod = paymentMethod {
    if (_amount < 0) {
      throw Exception('Jumlah tidak boleh negatif pada inisialisasi');
    }
  }

  // Expense harian cepat, named positional
  Expense.quick({
    required String description,
    required double amount,
    required String category,
  }) : _description = description,
       _amount = amount,
       _category = category,
       _date = DateTime.now(),
       _notes = null,
       _isPaid = false,
       _paymentMethod = 'Tunai';

  // Tagihan bulanan berulang
  Expense.monthlyBill(
    String description,
    double amount, {
    String paymentMethod = 'Auto-bayar',
  }) : _description = description,
       _amount = amount,
       _category = 'Tagihan',
       _paymentMethod = paymentMethod,
       _date = DateTime.now(),
       _notes = 'Berulang bulanan',
       _isPaid = true;

  // Pembelian kartu kredit
  Expense.creditCard(
    String description,
    double amount,
    String category, {
    String? notes,
  }) : _description = description,
       _amount = amount,
       _category = category,
       _notes = notes,
       _date = DateTime.now(),
       _isPaid = false,
       _paymentMethod = 'Kartu Kredit';

  // Pembelian tunai (sudah lunas)
  Expense.cash(
    String description,
    double amount,
    String category, {
    String? notes,
  }) : _description = description,
       _amount = amount,
       _category = category,
       _notes = notes,
       _date = DateTime.now(),
       _isPaid = true,
       _paymentMethod = 'Tunai';

  // Expense kemarin (untuk saat kamu lupa mencatat)
  Expense.yesterday(
    String description,
    double amount,
    String category,
  ) : _description = description,
       _amount = amount,
       _category = category,
       _date = DateTime.now().subtract(Duration(days: 1)),
       _notes = 'Dicatat terlambat',
       _isPaid = true,
       _paymentMethod = 'Tunai';

  void printDetails() {
    String paid = _isPaid ? '✅ Lunas' : '❌ Belum lunas';
    String noteText = _notes != null ? '\n   Catatan: $_notes' : '';
    print('─────────────────────────────');
    print('$_description');
    print('Jumlah: \$${_amount.toStringAsFixed(2)}');
    print('Kategori: $_category');
    print('Tanggal: ${_date.toString().split(' ')[0]}');
    print('Pembayaran: $_paymentMethod');
    print('Status: $paid$noteText');
  } // <--- Penutup kurawal yang benar untuk printDetails()

  // Getters
  String get description => _description;
  double get amount => _amount;
  String get category => _category;
  DateTime get date => _date;
  String? get notes => _notes;
  bool get isPaid => _isPaid;
  String get paymentMethod => _paymentMethod; // Ditambahkan getter untuk paymentMethod

  // Setters
  set amount(double value) {
    if (value < 0) throw Exception('Jumlah tidak boleh negatif');
    _amount = value;
  }

  set isPaid(bool value) => _isPaid = value;
  set notes(String? value) => _notes = value;
  
  // Setter untuk paymentMethod dan category tidak ada di kode asli, jadi saya tidak menambahkannya.

  // Method pengecekan boolean
  bool isMajorExpense() => _amount > 100;
  bool isThisMonth() {
    DateTime now = DateTime.now();
    return _date.year == now.year && _date.month == now.month;
  }
  bool isToday() {
    DateTime now = DateTime.now();
    return _date.year == now.year && _date.month == now.month && _date.day == now.day;
  }
  bool isCategory(String cat) => _category == cat;
  bool isOlderThan(int days) => DateTime.now().difference(_date).inDays > days;

  // Method formatting
  String getFormattedAmount() => 'Rp${_amount.toStringAsFixed(2)}';

  String getFormattedDate() {
    List<String> months = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun',
                           'Jul', 'Ags', 'Sep', 'Okt', 'Nov', 'Des'];
    return '${_date.day} ${months[_date.month - 1]} ${_date.year}';
  }

    String getSummary() {
    String emoji = isMajorExpense() ? '🔴' : '🟢';
    return '$emoji $_description: ${getFormattedAmount()} [$_category]';
  }

}
class ExpenseManager {
  List<Expense> _expenses = [];

  void addExpense(Expense expense) => _expenses.add(expense);

  // Total pengeluaran
  double getTotalSpending() {
    double total = 0;
    for (var expense in _expenses) {
      total += expense.amount;
    }
    return total;
  }

  // Total berdasarkan kategori
  double getTotalByCategory(String category) {
    double total = 0;
    for (var expense in _expenses) {
      if (expense.category == category) {
        total += expense.amount;
      }
    }
    return total;
  }

  // Rata-rata jumlah expense
  double getAverageExpense() {
    if (_expenses.isEmpty) return 0;
    return getTotalSpending() / _expenses.length;
  }

  // Expense terbesar
  Expense? getLargestExpense() {
    if (_expenses.isEmpty) return null;

    Expense largest = _expenses[0];
    for (var expense in _expenses) {
      if (expense.amount > largest.amount) {
        largest = expense;
      }
    }
    return largest;
  }

  // Expense terkecil
  Expense? getSmallestExpense() {
    if (_expenses.isEmpty) return null;

    Expense smallest = _expenses[0];
    for (var expense in _expenses) {
      if (expense.amount < smallest.amount) {
        smallest = expense;
      }
    }
    return smallest;
  }

  // Hitung berdasarkan kategori
  int countByCategory(String category) {
    int count = 0;
    for (var expense in _expenses) {
      if (expense.category == category) {
        count++;
      }
    }
    return count;
  }

  // Dapatkan semua kategori unik
  List<String> getAllCategories() {
    List<String> categories = [];
    for (var expense in _expenses) {
      if (!categories.contains(expense.category)) {
        categories.add(expense.category);
      }
    }
    return categories;
  }

  // Total yang belum dibayar
  double getTotalUnpaid() {
    double total = 0;
    for (var expense in _expenses) {
      if (!expense.isPaid) {
        total += expense.amount;
      }
    }
    return total;
  }

  // Dapatkan breakdown kategori (map kategori -> total)
  Map<String, double> getCategoryBreakdown() {
    Map<String, double> breakdown = {};
    for (var expense in _expenses) {
      if (breakdown.containsKey(expense.category)) {
        breakdown[expense.category] = breakdown[expense.category]! + expense.amount;
      } else {
        breakdown[expense.category] = expense.amount;
      }
    }
    return breakdown;
  }
}

void main() {
  var manager = ExpenseManager();

  manager.addExpense(Expense(description: 'Coffee', amount: 4.50, category: 'Food'));
  manager.addExpense(Expense(description: 'Rent', amount: 1200.0, category: 'Bills', isPaid: true));
  manager.addExpense(Expense(description: 'Laptop', amount: 899.99, category: 'Electronics'));
  manager.addExpense(Expense(description: 'Lunch', amount: 15.75, category: 'Food'));
  manager.addExpense(Expense(description: 'Gas', amount: 45.00, category: 'Transport'));

  print('📊 STATISTIK:\n');
  print('Total pengeluaran: Rp${manager.getTotalSpending().toStringAsFixed(2)}');
  print('Rata-rata expense: Rp${manager.getAverageExpense().toStringAsFixed(2)}');
  print('Total belum dibayar: Rp${manager.getTotalUnpaid().toStringAsFixed(2)}');

  var largest = manager.getLargestExpense();
  if (largest != null) {
    print('Terbesar: ${largest.description} - Rp${largest.amount}');
  }

  var smallest = manager.getSmallestExpense();
  if (smallest != null) {
    print('Terkecil: ${smallest.description} - Rp${smallest.amount}');
  }

  print('\n📁 BREAKDOWN KATEGORI:');
  var breakdown = manager.getCategoryBreakdown();
  breakdown.forEach((category, total) {
    print('$category: Rp${total.toStringAsFixed(2)}');
  });
}
