enum ExpenseCategory { food, transport, fun }

class Expense {
  Expense({
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

    final String title;
    final double amount;
    final ExpenseCategory category;
    final DateTime date;

  Map<String, dynamic> toJson() { //tojson- hum jo v typein krte h wo object h json usko text form me convert kregx
    return <String, dynamic>{     //Returns a map where keys are String and values can be any type.
      'title': title,         //{json formxt..
      'amount': amount,              //..
      'category': category.name,      //..
      'date': date.toIso8601String(),   //...}
    };
  }

  factory Expense.fromJson(Map<String, dynamic> json) {      //we xre doing ts so tht dxtx sxved rhe xpp bnd krne k bxxd bhi
    final String categoryName = (json['category'] ?? 'food').toString();    //Gets category from JSON. Agar category missing ho, default food use karega.
    final ExpenseCategory category = ExpenseCategory.values.firstWhere(     //Finds matching category from your enum list.
          (ExpenseCategory item) => item.name == categoryName,
      orElse: () => ExpenseCategory.food,
    );

    final dynamic amountValue = json['amount']; //Gets amount from JSON.
    final double amount = amountValue is num    //Checks kya amount already number hai.
        ? amountValue.toDouble()                //If yes, convert it to double.
        : double.tryParse(amountValue.toString()) ?? 0; //Agar amount text form me hai, convert to double.

    final String? dateString = json['date'] as String?;  //Gets saved date as string.

    final DateTime date =
    dateString != null ? DateTime.parse(dateString) : DateTime.now();  //Agar saved date hai, usko DateTime me convert karega.

    return Expense(
      title: (json['title'] ?? '').toString(),  //Title JSON se lega. Agar missing hai, empty string.
      amount: amount,
      category: category,
      date: date,
    );
  }
}

extension ExpenseCategoryLabel on ExpenseCategory {
  String get label {
    switch (this) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.transport:
        return 'Transport';
      case ExpenseCategory.fun:
        return 'Fun';
    }
  }
}