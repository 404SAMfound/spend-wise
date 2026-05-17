import 'package:flutter/material.dart';
import 'package:app_dev/models/expense.dart';
import 'package:app_dev/models/todo.dart';
import 'package:app_dev/screens/expense_screen.dart';
import 'package:app_dev/screens/todo_screen.dart';
import 'dart:convert';
import 'package:app_dev/screens/dashboard_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';


void main() {
  runApp(const SpendWiseApp());      //runXpp- flutter ko boltx h ye xpp screen pe chxlxo, //spendwiseXpp- mxin Xpp widget h
}
class SpendWiseApp extends StatelessWidget {         //iska apna changing data/state ni h
  const SpendWiseApp({super.key});                   //constructor yk..

  @override
  Widget build(BuildContext context) {                                          // this makes UI
    return MaterialApp(                                                         //main app structure. material design use krta
      title: 'SpendWisely',
      debugShowCheckedModeBanner: false,                                        //Top-right ka red “DEBUG” banner hata deta hai.
      theme: ThemeData(                                                         //App ka overall theme set kar rahe ho.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),            //App ka main color purple set ho raha hai.
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFCADFED),
        appBarTheme: const AppBarTheme(centerTitle: false,
            backgroundColor: Color(0xFF253546),
            foregroundColor: Color(0xFFCADFED),
      ),                     //AppBar ka title center me nahi, left side me rahega.
      ),
      home: const SpendWiseHome(),
    );
  }
}

class SpendWiseHome extends StatefulWidget {                                    //homescreen h jisme state change hoti h like tab
  const SpendWiseHome({super.key});

  @override
  State<SpendWiseHome> createState() => _SpendWiseHomeState();                  //widget k object
}

class _SpendWiseHomeState extends State<SpendWiseHome> {   //Yahi actual changing data handle karta hai.
  static const String _expensesKey = 'spendwise_expenses';
  static const String _todosKey = 'spendwise_todos';
  int _selectedTab = 0;

  final List<Expense> _expenses = <Expense>[];                                  //0 means Expenses tab.
  final List<Todo> _todos = <Todo>[];                                           //1 means Todo tab.

// ── ACTION METHODS ──────────────────────────────────────────────
@override
void initState() {
super.initState();
_loadSavedData();
}

Future<void> _loadSavedData() async {   //hmne jo sxve kiyx h dxtx usko loxd krne k kxxm  xsync- jb kisi process me time lgrx hotx h toh fetch kr rhx hotx
final SharedPreferences prefs =
await SharedPreferences.getInstance();  //xwxit- xsync n ts both work together. xsync trigger then wxwit mxkes it wxit so tht complete fetch ho n instxntly dxtx loxd kr de

    final List<String> savedExpenses =    //finxl kyx show ho hogi xfter fetching wo show kregx
    prefs.getStringList(_expensesKey) ?? <String>[];
    final List<String> savedTodos =
    prefs.getStringList(_todosKey) ?? <String>[];

    final List<Expense> parsedExpenses =    //converted json se object wxli form me decode krre h
    savedExpenses.map((String item) {
    final dynamic decoded = jsonDecode(item);
    return Expense.fromJson(
    decoded is Map<String, dynamic> ? decoded: <String, dynamic>{},
);
    }).toList();

    final List<Todo> parsedTodos = savedTodos.map((String item) {
    final dynamic decoded = jsonDecode(item);
    return Todo.fromJson(
    decoded is Map<String, dynamic> ? decoded: <String, dynamic>{},
    );
      }).toList();

  if (!mounted) return;  //crxsh hone se bchxyegx due to

  setState(() { //ui ko rebuild kregx
    _expenses
    ..clear()
        ..addAll(parsedExpenses)
        ..sort((Expense a, Expense b) => b.date.compareTo(a.date));
    _todos
      ..clear()
      ..addAll(parsedTodos)
      ..sort((Todo a, Todo b) {
        if (a.isDone != b.isDone) return a.isDone ? 1 : -1;  //
        return b.createdAt.compareTo(a.createdAt);
      });
  });
}

  Future<void> _saveData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final List<String> expenseJson = _expenses
        .map((Expense item) => jsonEncode(item.toJson()))
        .toList();

    final List<String> todoJson = _todos
        .map((Todo item) => jsonEncode(item.toJson()))
        .toList();

    await prefs.setStringList(_expensesKey, expenseJson);
    await prefs.setStringList(_todosKey, todoJson);
  }


  void _openDashboard() {         //dxshboxrd open krne k liye method
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DashboardScreen(
          expenses: _expenses,
          todos: _todos,
        ),
      ),
    );
  }

  void _addExpense(Expense expense) {                             //Ye function naya expense add karta hai.
    setState(() {
      _expenses.add(expense);
      _expenses.sort((Expense a, Expense b) => b.date.compareTo(a.date));       //Expenses ko date ke according sort karta hai.
    });
    _saveData();
  }

  void _deleteExpense(int index) {                                              //Expense delete karne ka function.
    setState(() {
      _expenses.removeAt(index);                                        //Jis position/index ka expense hai, usko delete kar deta hai.
    });
    _saveData();
  }

  void _addTodo(String title) {     //Naya todo add karta hai.
    setState(() {
      _todos.add(Todo(title: title, createdAt: DateTime.now()));
    });
    _saveData();
  }

  void _deleteTodo(int index) {    //Todo delete karne ka function.
    setState(() {
      _todos.removeAt(index);
    });
    _saveData();
  }

  void _toggleTodo(int index) {     //Todo complete/incomplete change karta hai.
    setState(() {
      _todos[index].isDone = !_todos[index].isDone;     //Agar todo complete hai, incomplete ho jayega Agar incomplete hai, complete ho jayega.
      _todos.sort((Todo a, Todo b)  {
        if(a.isDone != b.isDone) return a.isDone ? 1 : -1;
        return b.createdAt.compareTo(a.createdAt);
      });
    });
    _saveData();
  }


// ── BUILD ────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {        //Home screen ka UI ban raha hai.
    final List<String> titles = <String>['Expenses', 'Todo List'];  //AppBar title ke liye list hai.

    return GestureDetector(              //Screen touch detect karne ke liye.
      onTap: () => FocusScope.of(context).unfocus(),  //Jab user screen pe kahin tap karega, keyboard hide ho jayega.
      child: Scaffold(                        //Screen ka basic structure. Isme appBar, body, bottomNavigationBar hota hai.
        appBar: AppBar(
          title: Text(titles[_selectedTab],
            style: const TextStyle(
              color: Color(0xFFEAE6FF),
              fontWeight: FontWeight.w300,
              fontSize: 24,
            ),
          ),
          actions: [
            IconButton(
                onPressed: _openDashboard,
                icon: const Icon(Icons.dangerous_outlined),
                tooltip: 'Open dashboard',
            )
          ],
        ),
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/bg.jpeg'),
              fit: BoxFit.cover,
            ),
          ),
          child: _selectedTab == 0
              ? ExpenseScreen(
            expenses: _expenses,
            onAddExpense: _addExpense,
            onDeleteExpense: _deleteExpense,
          )
              : TodoScreen(
            todos: _todos,
            onAddTodo: _addTodo,
            onToggleTodo: _toggleTodo,
            onDeleteTodo: _deleteTodo,
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(  //Neeche wala tab bar.
          currentIndex: _selectedTab,
          onTap: (int index) {
            setState(() {
              _selectedTab = index;
            });
          },
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(
              backgroundColor: const Color(0xFFCADFED),
              icon: Icon(Icons.account_balance_wallet_outlined),
              label: 'Expenses',
            ),
            BottomNavigationBarItem(
              backgroundColor: const Color(0xFFCADFED),
              icon: Icon(Icons.checklist_outlined),
              label: 'Todo',
            ),
          ],
        ),
      ),
    );
  }
} //main() → SpendWiseApp → MaterialApp → SpendWiseHome