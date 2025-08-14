import 'package:expense_tracker_app/models/expense.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  //harcoded data
  final List<Expense> expenses = [
    Expense(
      title: 'Groceries',
      amount: 90000,
      date: DateTime.now(),
      category: Category.bills,
      ),
  ];


@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Tracker')),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            showModalBottomSheet(
              context: context,
              builder: (ctx) {
                return Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('This is where the text will go'),);
              }
            );
          },
          child: Icon(Icons.add),
          ),
        body: ListView.builder(
          itemCount: expenses.length,
          itemBuilder: (context, index) {
            final expense = expenses[index];
            return ListTile(
              leading: CircleAvatar(
                child: Text(expense.category.name[0].toUpperCase()),
              ),
              title: Text(expense.title),
              subtitle: Text(
                '${expense.date.day}/${expense.date.month}/${expense.date.year}'
              ),
              trailing: Text('₦${expense.amount.toStringAsFixed(2)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16
              ),
            ));

          }
        
        ));
  }
}