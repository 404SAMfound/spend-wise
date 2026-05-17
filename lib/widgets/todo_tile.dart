import 'package:flutter/material.dart';
import 'package:app_dev/models/todo.dart';
import 'package:intl/intl.dart';

class TodoTile extends StatelessWidget {
  const TodoTile({super.key, required this.todo, required this.onChanged}); //click krne pe some rextion show honx

  final Todo todo;
  final ValueChanged<bool?> onChanged;      //ek bxr tick kr diyx to tick h we cxnt chxnge it xgxin

  @override
  Widget build(BuildContext context) {   //screen pr kyx dikhxnx wo yhx likhenge
    return Card(                          //ek cxrd bxnx rhx h
      color: const Color(0x55CADFED),
      elevation: 8,
      margin: const EdgeInsets.symmetric(vertical: 4), //cxrd ke upxr 4px ki spxcing
      child: CheckboxListTile(
        value: todo.isDone,
        onChanged: onChanged,
        title: Text(
          todo.title,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
            decoration:
            todo.isDone ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          'Added on ${DateFormat.yMMMd().format(todo.createdAt)}',
          style: const TextStyle(color: Colors.white),

        ),
      ),
    );
  }
}