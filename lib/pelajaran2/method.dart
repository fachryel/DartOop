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

}

void main(){
  var kopi = Expense(description: 'Kopi', amount: 4.50, category: 'Makanan', date: DateTime.now());
  var naget = Expense(description: 'Nugget Sigma', amount: 9999.99, category: 'Makanan', date: DateTime.now());
  
  
  print(naget.getSummary());
  print('Afkh besar? ${naget.isMajorExpense()}');
  print('Terformat: ${naget.getFormattedAmount()}');
  print('');
  print(kopi.getSummary());
  print('Afkh besar? ${kopi.isMajorExpense()}');
  print('Terformat: ${kopi.getFormattedAmount()}');

  /* 
   var expenses = [
    Expense(
      description: 'Kopi',
      amount: 4.50,
      category: 'Makanan',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Makan siang di kafe',
      amount: 12.75,
      category: 'Makanan',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Makan Nugget',
      amount: 99.99,
      category: 'Makanan',
      date: DateTime.now(),
    )
  ];
  
  for(var expense in expenses){
    expense.printDetails();
  } */

 /*
 ```dart
class Expense {
  // Properties
  String description;
  double amount;
  String category;
  DateTime date;

  // Constructor dengan named parameters
  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  // Method: Print informasi detail
  void printDetails() {
    print('━━━━━━━━━━━━━━━━━━━━');
    print('📝 Deskripsi: $description');
    print('💵 Jumlah: ${getFormattedAmount()}');
    print('📁 Kategori: $category');
    print('📅 Tanggal: ${getFormattedDate()}');
    if (isMajorExpense()) {
      print('⚠️  Ini pengeluaran besar!');
    }
    print('━━━━━━━━━━━━━━━━━━━━');
  }

  // Method: Cek apakah pengeluaran besar
  bool isMajorExpense() {
    return amount > 100;
  }

  // Method: Dapatkan ringkasan satu baris
  String getSummary() {
    String emoji = isMajorExpense() ? '🔴' : '🟢';
    return '$emoji $description: ${getFormattedAmount()} [$category]';
  }

  // Method: Dapatkan amount terformat dengan 2 desimal
  String getFormattedAmount() {
    return '\$${amount.toStringAsFixed(2)}';
  }

  // Method: Dapatkan tanggal terformat (tanpa waktu)
  String getFormattedDate() {
    return date.toString().split(' ')[0];
  }
}

void main() {
  print('🏦 PENGELUARAN SAYA\n');

  // Buat banyak expenses
  var expenses = [
    Expense(
      description: 'Sewa bulanan',
      amount: 1200.00,
      category: 'Tagihan',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Belanja',
      amount: 67.50,
      category: 'Makanan',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Kopi',
      amount: 4.50,
      category: 'Makanan',
      date: DateTime.now(),
    ),
    Expense(
      description: 'HP baru',
      amount: 799.99,
      category: 'Elektronik',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Bensin',
      amount: 45.00,
      category: 'Transport',
      date: DateTime.now(),
    ),
  ];

  // Print ringkasan untuk setiap expense
  print('RINGKASAN:');
  for (var expense in expenses) {
    print(expense.getSummary());
  }

  print('\n');

  // Print detail untuk pengeluaran besar
  print('PENGELUARAN BESAR (>\$100):');
  for (var expense in expenses) {
    if (expense.isMajorExpense()) {
      expense.printDetails();
      print('');
    }
  }

  // Hitung total
  double total = 0;
  for (var expense in expenses) {
    total += expense.amount;
  }
  print('💰 TOTAL PENGELUARAN: \$${total.toStringAsFixed(2)}');
}

```
   */
}