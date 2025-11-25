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


void main(){
  var expenses = [ //food expenses list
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

  int foodCount = 0;

  for(var expense in expenses){
    if(expense.category == 'Makanan'){
      foodCount += 1;
    }
  }
  print('Jumlah pengeluaran makanan: $foodCount');
}