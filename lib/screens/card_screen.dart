import 'package:flutter/material.dart';
import 'package:now/screens/vertical_categories_list_builder.dart';

class CardScreen extends StatelessWidget {
  const CardScreen({super.key, required this.category});
  final String category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Colors.transparent,
        title: Center(
          child: Text(
            category,
            style: TextStyle(color: Colors.amber, fontSize: 22),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [VerticalCategoriesListBuilder(category: category)],
      ),
    );
  }
}
