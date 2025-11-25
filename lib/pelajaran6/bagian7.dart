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
  }

  // Getters
  String get description => _description;
  double get amount => _amount;
  String get category => _category;
  DateTime get date => _date;
  String? get notes => _notes;
  bool get isPaid => _isPaid;
  String get paymentMethod => _paymentMethod;

  // Setters
  set amount(double value) {
    if (value < 0) throw Exception('Jumlah tidak boleh negatif');
    _amount = value;
  }

  set isPaid(bool value) => _isPaid = value;
  set notes(String? value) => _notes = value;
  
  // 🆕 METHOD BARU 1: Mengubah Kategori (diimplementasikan sebagai setter)
  set category(String newCategory) {
    if (newCategory.trim().isEmpty) throw Exception('Kategori tidak boleh kosong.');
    _category = newCategory;
  }

  // 🆕 METHOD BARU 2: Mengubah status menjadi LUNAS
  void markAsPaid() {
    if (!_isPaid) {
      _isPaid = true;
      _notes = (_notes ?? '') + ' [Lunas pada ${DateTime.now().toString().split(' ')[0]}]';
    } else {
      print('Status sudah Lunas.');
    }
  }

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
  
  String getCategoryEmoji() {
      switch (_category.toLowerCase()) {
          case 'food': return '🍔';
          case 'transport': return '🚗';
          case 'bills': return '🧾';
          case 'electronics': return '💻';
          case 'tagihan': return '🧾';
          case 'telekomunikasi': return '📡';
          default: return '🏷️';
      }
  }

  String getFullDisplay() {
    String paid = _isPaid ? '✅' : '❌';
    String noteText = _notes != null ? ' - $_notes' : '';
    return '$paid ${getCategoryEmoji()} $_description: ${getFormattedAmount()} ($paymentMethod)$noteText';
  }
}

class ExpenseManager {
  List<Expense> _expenses = [];

  // === METHOD TAMBAH ===
  void addExpense(Expense expense) {
    _expenses.add(expense);
  }

  void addMultipleExpenses(List<Expense> expenses) {
    _expenses.addAll(expenses);
    print('✅ Ditambahkan ${expenses.length} expenses');
  }

  // === METHOD GET ===
  List<Expense> getAllExpenses() => List.from(_expenses);

  int getCount() => _expenses.length;

  bool isEmpty() => _expenses.isEmpty;

  Expense? getExpenseAt(int index) {
    if (index < 0 || index >= _expenses.length) return null;
    return _expenses[index];
  }

  // === METHOD FILTER ===
  List<Expense> getByCategory(String category) {
    return _expenses.where((e) => e.category == category).toList();
  }

  List<Expense> getByAmountRange(double min, double max) {
    return _expenses.where((e) => e.amount >= min && e.amount <= max).toList();
  }

  List<Expense> getMajorExpenses() {
    return _expenses.where((e) => e.isMajorExpense()).toList();
  }

  List<Expense> getThisMonth() {
    return _expenses.where((e) => e.isThisMonth()).toList();
  }

  List<Expense> getPaidExpenses() {
    return _expenses.where((e) => e.isPaid).toList();
  }

  List<Expense> getUnpaidExpenses() {
    return _expenses.where((e) => !e.isPaid).toList();
  }
  
  // 🆕 METHOD BARU 3: Filter Expense berdasarkan Umur
  List<Expense> getOlderThan(int days) {
    return _expenses.where((e) => e.isOlderThan(days)).toList();
  }
  
  // 🆕 METHOD BARU 4: Menandai semua yang Belum Lunas menjadi Lunas
  int markAllUnpaidAsPaid() {
    int count = 0;
    for (var expense in _expenses) {
      if (!expense.isPaid) {
        expense.markAsPaid(); 
        count++;
      }
    }
    print('✅ Berhasil menandai $count expenses sebagai Lunas.');
    return count;
  }


  // === METHOD STATISTIK ===
  double getTotalSpending() {
    return _expenses.fold(0.0, (sum, e) => sum + e.amount);
  }

  double getTotalByCategory(String category) {
    return _expenses
        .where((e) => e.category == category)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  double getAverageExpense() {
    if (_expenses.isEmpty) return 0;
    return getTotalSpending() / _expenses.length;
  }

  double getTotalUnpaid() {
    return _expenses
        .where((e) => !e.isPaid)
        .fold(0.0, (sum, e) => sum + e.amount);
  }

  Expense? getLargestExpense() {
    if (_expenses.isEmpty) return null;
    return _expenses.reduce((a, b) => a.amount > b.amount ? a : b);
  }

  Expense? getSmallestExpense() {
    if (_expenses.isEmpty) return null;
    return _expenses.reduce((a, b) => a.amount < b.amount ? a : b);
  }

  int countByCategory(String category) {
    return _expenses.where((e) => e.category == category).length;
  }

  List<String> getAllCategories() {
    return _expenses.map((e) => e.category).toSet().toList();
  }

  Map<String, double> getCategoryBreakdown() {
    Map<String, double> breakdown = {};
    for (var expense in _expenses) {
      breakdown[expense.category] =
          (breakdown[expense.category] ?? 0) + expense.amount;
    }
    return breakdown;
  }

  Map<String, int> getCategoryCounts() {
    Map<String, int> counts = {};
    for (var expense in _expenses) {
      counts[expense.category] = (counts[expense.category] ?? 0) + 1;
    }
    return counts;
  }

  // === METHOD SORT ===
  List<Expense> sortByAmountDesc() {
    List<Expense> sorted = List.from(_expenses);
    sorted.sort((a, b) => b.amount.compareTo(a.amount));
    return sorted;
  }

  List<Expense> sortByAmountAsc() {
    List<Expense> sorted = List.from(_expenses);
    sorted.sort((a, b) => a.amount.compareTo(b.amount));
    return sorted;
  }

  List<Expense> sortByDateDesc() {
    List<Expense> sorted = List.from(_expenses);
    sorted.sort((a, b) => b.date.compareTo(a.date));
    return sorted;
  }

  List<Expense> sortByCategory() {
    List<Expense> sorted = List.from(_expenses);
    sorted.sort((a, b) => a.category.compareTo(b.category));
    return sorted;
  }

  // === METHOD HAPUS ===
  bool removeExpenseAt(int index) {
    if (index < 0 || index >= _expenses.length) return false;
    _expenses.removeAt(index);
    return true;
  }

  bool removeExpenseByDescription(String description) {
    int initialLength = _expenses.length;
    _expenses.removeWhere((e) => e.description == description);
    return _expenses.length < initialLength;
  }

  int removeByCategory(String category) {
    int initialLength = _expenses.length;
    _expenses.removeWhere((e) => e.category == category);
    return initialLength - _expenses.length;
  }

  void clearAll() {
    _expenses.clear();
  }

  // === METHOD PENCARIAN ===
  List<Expense> searchByDescription(String query) {
    String lowerQuery = query.toLowerCase();
    return _expenses
        .where((e) => e.description.toLowerCase().contains(lowerQuery))
        .toList();
  }

  int findIndexByDescription(String description) {
    return _expenses.indexWhere((e) => e.description == description);
  }

  // === METHOD LAPORAN ===
  void printSummary() {
    print('\n═══════════════════════════════════');
    print('💰 RINGKASAN PENGELUARAN');
    print('═══════════════════════════════════');
    print('Total expenses: ${getCount()}');
    print('Total yang dikeluarkan: Rp${getTotalSpending().toStringAsFixed(2)}');
    print('Rata-rata expense: Rp${getAverageExpense().toStringAsFixed(2)}');
    print('Total belum dibayar: Rp${getTotalUnpaid().toStringAsFixed(2)}');

    var largest = getLargestExpense();
    if (largest != null) {
      print('Terbesar: ${largest.description} (Rp${largest.amount})');
    }

    print('═══════════════════════════════════\n');
  }

  void printCategoryReport() {
    print('\n📊 BREAKDOWN KATEGORI\n');
    var breakdown = getCategoryBreakdown();
    var counts = getCategoryCounts();
    double total = getTotalSpending();

    breakdown.forEach((category, amount) {
      double percentage = (amount / total) * 100;
      int count = counts[category] ?? 0;
      print('$category:');
      print('  Jumlah: Rp${amount.toStringAsFixed(2)} (${percentage.toStringAsFixed(1)}%)');
      print('  Banyak: $count expenses');
      print('');
    });
  }

  void printAllExpenses() {
    print('\n📋 SEMUA EXPENSES\n');
    if (_expenses.isEmpty) {
      print('Tidak ada expenses untuk ditampilkan');
      return;
    }

    for (int i = 0; i < _expenses.length; i++) {
      print('${i + 1}. ${_expenses[i].getFullDisplay()}');
    }
    print('');
  }
}

void main() {
  var manager = ExpenseManager();

  // Tambah expenses
  manager.addExpense(Expense(description: 'Coffee', amount: 4.50, category: 'Food'));
  manager.addExpense(Expense(description: 'Rent', amount: 1200.0, category: 'Bills', isPaid: true));
  manager.addExpense(Expense(description: 'Laptop', amount: 899.99, category: 'Electronics'));
  manager.addExpense(Expense(description: 'Lunch', amount: 15.75, category: 'Food'));
  manager.addExpense(Expense(description: 'Gas', amount: 45.00, category: 'Transport'));
  manager.addExpense(Expense(description: 'Groceries', amount: 127.50, category: 'Food', isPaid: true));

  // Print laporan
  manager.printSummary();
  manager.printCategoryReport();
  manager.printAllExpenses();

  // Filter dan tampilkan
  print('🍔 EXPENSES MAKANAN:');
  for (var expense in manager.getByCategory('Food')) {
    print('  ${expense.getSummary()}');
  }

  print('\n🔴 MAJOR EXPENSES:');
  for (var expense in manager.getMajorExpenses()) {
    print('  ${expense.getSummary()}');
  }
}
