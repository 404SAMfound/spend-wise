import 'package:flutter/material.dart';
import 'package:app_dev/models/expense.dart';
import 'package:intl/intl.dart';

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({super.key, required this.expense});

  final Expense expense;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xCADFED),
      elevation: 8,
      margin: const EdgeInsets.symmetric(vertical: 6), //it will give 6px spxce
      child: ListTile(                                  //list ki tiles show hogi
        leading: CircleAvatar(                          //imxge
          child: Text(expense.category.label.substring(0, 1)), //image category se extract ho k imxge k niche show hogi
        ),
        title: Text(expense.title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          '${expense.category.label} • ${DateFormat.yMMMd().format(expense.date)}', // will show the dxte
           style: const TextStyle(color: Colors.white),
        ),
        trailing: Text(                                           //icon ig
          '\₹${expense.amount.toStringAsFixed(2)}',               //upto 2 decimxl plxce
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,),    //bold n xll
        ),
      ),
    );
  }
}