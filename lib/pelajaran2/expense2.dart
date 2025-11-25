class Expense {
  // Properties (juga disebut instance variables atau fields)
  String description;
  double amount;
  String category;
  DateTime date;

  //named Constructor diperlukan untuk null safety
  Expense({
    //nama method constructor harus sama dengan nama class
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  //*Rekomendasi: Gunakan named parameters untuk class dengan banyak properties. Lebih mudah dibaca dan mencegah kesalahan!
  //*contoh psoitional constructor
  //*Expense(this.description, this.amount, this.category, this.date);
}

void main() {
  //buat list untuk menyimpan banyak
  var expenses = [
    Expense(
      description: 'Kopi',
      amount: 4.50,
      category: 'Makanan',
      date: DateTime.now(),
    ),
        Expense(
      description: 'Uber ke kantor',
      amount: 8.20,
      category: 'Transport',
      date: DateTime.now(),
    ),
    Expense(
      description: 'Tiket bioskop',
      amount: 12.00,
      category: 'Hiburan',
      date: DateTime.now(),
    ),
  ];

  print('My Pengeluaran: ');
  for(var expense in expenses){
    print('${expense.description}: \$${expense.amount}');
  }

  double total = 0;
  for(var expense in expenses){
    total += expense.amount;
  }
  print('\nTotal pengeluaran: \$${total.toStringAsFixed(2)}');
}
