class Expense{
  String description;
  double amount;
  String category;
  DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date
  });

  //method printdetail
  void printDetails(){
    print('━━━━━━━━━━━━━━━━━━━━');
    print('📝 Deskripsi: $description');
    print('💵 Jumlah: \$${amount.toStringAsFixed(2)}');
    print('📁 Kategori: $category');
    print('📅 Tanggal ${date.toString().split(' ')[0]}');
    print('━━━━━━━━━━━━━━━━━━━━');
  }

//method dengan boolean return
  bool isMajorExpense(){
    return amount > 100;
  }
  //method dengan string return
  String getSummary(){
    return '$description: \$${amount.toStringAsFixed(2)} [$category]';
  }
  //method dengan amount terformat
  String getFormattedAmount() {
    return '\$${amount.toStringAsFixed(2)}';
  }

  String getFormattedDate() {
    return date.toString().split(' ')[0];
  }

  bool isThisMonth(){
    return date.month == DateTime.now().month;
  }

  bool isFood(){
    return category.contains('Makanan');
  }

  int getDaysAgo(){
    return DateTime.now().difference(date).inDays;
  }

  
}

void main(){
  var expenses = [
     Expense(
      description: 'Sewa',
      amount: 1200.00,
      category: 'Tagihan',
      date: DateTime(2025, 10, 1),
    ),
    Expense(
      description: 'Makan siang',
      amount: 15.50,
      category: 'Makanan',
      date: DateTime(2025, 10, 5),
    ),
    Expense(
      description: 'Kopi',
      amount: 4.50,
      category: 'Makanan',
      date: DateTime(2025, 10, 6),
    ),
    Expense(
      description: 'Belanja',
      amount: 89.30,
      category: 'Makanan',
      date: DateTime(2025, 10, 7),
    ),
    Expense(
      description: 'Uber',
      amount: 12.00,
      category: 'Transport',
      date: DateTime(2025, 10, 8),
    ),
  ];

  print('PENGELUARAN BULAN INI:');
  for (var expense in expenses) {
    if (expense.isThisMonth()) {
      print(expense.getSummary());
    }
  }

  // 2. Total expense makanan
  double foodTotal = 0;
  for (var expense in expenses) {
    if (expense.category == 'Makanan') {
      foodTotal += expense.amount;
    }
  }
  print('\nTotal makanan: \$${foodTotal.toStringAsFixed(2)}');

  // 3. Temukan expense terbesar
  Expense? largest;
  for (var expense in expenses) {
    if (largest == null || expense.amount > largest.amount) {
      largest = expense;
    }
  }
  print('Terbesar: ${largest?.getSummary()}');

  // 4. Hitung pengeluaran besar
  int majorCount = 0;
  for (var expense in expenses) {
    if (expense.isMajorExpense()) {
      majorCount++;
    }
  }
  print('Pengeluaran besar: $majorCount');
}