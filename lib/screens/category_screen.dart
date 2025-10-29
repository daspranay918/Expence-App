import 'package:expense_app/widgets/category_screen/category_fetcher.dart';
import 'package:expense_app/widgets/expense_form.dart';
import 'package:flutter/material.dart';
// import '../../../../copy/expense_app-main/expense_app-main/lib/widgets/category_screen/category_fetcher.dart';
// import '../../../../copy/expense_app-main/expense_app-main/lib/widgets/expense_form.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});
  static const name = '/category_screen'; // for routes
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
      ),
      body: const CategoryFetcher(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const ExpenseForm(),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
