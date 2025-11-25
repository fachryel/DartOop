class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  // Default Constructor biasa
  Expense(this.description, this.amount, this.category, this.date);

  // Named constructor - mengasumsikan tanggal hari ini
  Expense.quick(this.description, this.amount, this.category)
    : date = DateTime.now();

  // 3. Named Constructor tagihan bulanan - mengasumsikan kategori "Tagihan" (style variabel positional)
  Expense.monthly(this.description, this.amount)
    : category = 'Tagihan',
      date = DateTime.now();

  // 4. Constructor kemarin - untuk saat kamu lupa mencatat (style variabel positional)
  Expense.yesterday(this.description, this.amount, this.category)
    : date = DateTime.now().subtract(Duration(days: 1));

  Expense.subscription(this.description, this.amount)
    : category = 'Hiburan',
      date = DateTime.now();

  Expense.weekly(this.description, double weeklyAmount)
    : amount = weeklyAmount * 52, // Konversi ke tahunan
      category = 'Berulang',
      date = DateTime.now();
  void printDetails() {
    print(
      '$description: \$${amount.toStringAsFixed(2)} [$category] pada ${date.toString().split(' ')[0]}',
    );
  }
}

void main() {
  print('PENGELUARAN SAYA:\n');

  // Menggunakan constructor berbeda
  var rent = Expense.monthly('Sewa', 1200.0);
  var coffee = Expense.quick('Kopi', 4.50, 'Makanan');
  var dinner = Expense.yesterday('Makan malam', 35.00, 'Makanan');
  var vacation = Expense(
    'Tiket pesawat',
    450.0,
    'Travel',
    DateTime(2025, 12, 20),
  );

  rent.printDetails();
  coffee.printDetails();
  dinner.printDetails();
  vacation.printDetails();
}

/*
void main() {
  var netflix = Expense.subscription('Netflix', 15.99);
  var coffee = Expense.weekly('Kebiasaan kopi', 25.00);  // $25/minggu

  netflix.printDetails();
  print('Kopi tahunan: \$${coffee.amount.toStringAsFixed(2)}');
}
*/