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
  //buat objek dengan class
  var coffee = Expense(
    description: 'Kopi',
    amount: 4.50,
    category: 'Makanan',
    date: DateTime.now(),
  );

  var lunch = Expense(
    description: 'Makan siang di kafe',
    amount: 12.75,
    category: 'Makanan',
    date: DateTime.now(),
  );

  var netflix = Expense(
    description: 'Langganan Netflix',
    amount: 15.99,
    category: 'Hiburan',
    date: DateTime.now(),
  );
  print('${coffee.description}: \$${coffee.amount}');
  print('${lunch.description}: \$${lunch.amount}');
  print('${netflix.description}: \$${netflix.amount}');
}
