import 'package:expense_app/widgets/expense_screen/expense_fetcher.dart';
import 'package:flutter/material.dart';
// import '../../../../copy/expense_app-main/expense_app-main/lib/widgets/expense_screen/expense_fetcher.dart';

class ExpenseScreen extends StatelessWidget {
  const ExpenseScreen({super.key});
  static const name = '/expense_screen';
  @override
  Widget build(BuildContext context) {
    // get the argument passed from category_card.
    final category = ModalRoute.of(context)!.settings.arguments as String;
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Screen')),
      body: ExpenseFetcher(category),
    );
  }
}
