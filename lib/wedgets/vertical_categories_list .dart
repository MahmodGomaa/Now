import 'package:flutter/material.dart';
import 'package:now/models/constants.dart';
import 'package:now/screens/vertical_litems.dart';

class VerticalCategoriesListView extends StatelessWidget {
  const VerticalCategoriesListView({super.key, required this.verticalCategories});
  final List<VerticalCategoryModel> verticalCategories;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(addAutomaticKeepAlives: false, (
        context,
        index,
      ) {
        return VerticalItems(verticalCategory: verticalCategories[index]);
      }, childCount: verticalCategories.length),
    );
  }

}
