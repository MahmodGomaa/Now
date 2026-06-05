import 'package:flutter/material.dart';
import 'package:now/models/constants.dart';
import 'package:now/screens/horizontal_items.dart';

List<HorizontalCategoryModel> categories = [
  HorizontalCategoryModel(image: 'assets/business.jpg', name: 'Business'),
  HorizontalCategoryModel(image: 'assets/sports.jpg', name: 'Sports'),
  HorizontalCategoryModel(image: 'assets/health.jpg', name: 'Health'),
  HorizontalCategoryModel(
    image: 'assets/entertainment.jpg',
    name: 'Entertainment',
  ),
  HorizontalCategoryModel(image: 'assets/technology.jpg', name: 'Technology'),
];

class CategoriesListView extends StatelessWidget {
  const CategoriesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (BuildContext context, int index) {
          return HorizontalItems(horizontalcategory: categories[index]);
        },
      ),
    );
  }
}
