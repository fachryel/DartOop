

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

  void addExpense(Expense expense) {
    _expenses.add(expense);
    print('✅ Ditambahkan: ${expense.description}');
  }

    List<Expense> getAllExpenses() => List.from(_expenses);

  // Hapus expense berdasarkan index
  bool removeExpenseAt(int index) {
    if (index < 0 || index >= _expenses.length) {
      print('❌ Index tidak valid');
      return false;
    }
    var removed = _expenses.removeAt(index);
    print('🗑️ Dihapus: ${removed.description}');
    return true;
  }

  // Hapus expense berdasarkan deskripsi
  bool removeExpenseByDescription(String description) {
    for (int i = 0; i < _expenses.length; i++) {
      if (_expenses[i].description == description) {
        var removed = _expenses.removeAt(i);
        print('🗑️ Dihapus: ${removed.description}');
        return true;
      }
    }
    print('❌ Expense tidak ditemukan: $description');
    return false;
  }

  // Hapus semua expenses di kategori tertentu
  int removeByCategory(String category) {
    int count = 0;
    _expenses.removeWhere((expense) {
      if (expense.category == category) {
        count++;
        return true;
      }
      return false;
    });
    print('🗑️ Dihapus $count expenses dari kategori: $category');
    return count;
  }

  // Bersihkan semua expenses
  void clearAll() {
    int count = _expenses.length;
    _expenses.clear();
    print('🗑️ Dibersihkan semua $count expenses');
  }

  // Update expense di index tertentu
  bool updateExpense(int index, Expense newExpense) {
    if (index < 0 || index >= _expenses.length) {
      print('❌ Index tidak valid');
      return false;
    }
    _expenses[index] = newExpense;
    print('✏️ Expense diupdate di index $index');
    return true;
  }

  // Dapatkan expense berdasarkan index
  Expense? getExpenseAt(int index) {
    if (index < 0 || index >= _expenses.length) {
      return null;
    }
    return _expenses[index];
  }

  // Cari index expense berdasarkan deskripsi
  int findIndexByDescription(String description) {
    for (int i = 0; i < _expenses.length; i++) {
      if (_expenses[i].description == description) {
        return i;
      }
    }
    return -1;
  }
}

void main() {
  var manager = ExpenseManager();

  manager.addExpense(Expense.quick(description: 'Coffee', amount: 4.50, category: 'Food'));
  manager.addExpense(Expense.quick(description: 'Lunch', amount: 15.75, category: 'Food'));
  manager.addExpense(Expense.quick(description: 'Gas', amount: 45.00, category: 'Transport'));

  print('\n--- Menghapus ---');
  manager.removeExpenseByDescription('Coffee');

  print('\n--- Mengupdate ---');
  int index = manager.findIndexByDescription('Lunch');
  if (index != -1) {
    manager.updateExpense(index, Expense.quick(description: 'Dinner', amount: 25.00, category: 'Food'));
  }

  print('\n--- List akhir ---');
  for (var expense in manager.getAllExpenses()) {
    print(expense.getSummary());
  }
}
