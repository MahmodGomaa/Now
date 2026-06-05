import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:now/models/constants.dart';
import 'package:now/services/news_service.dart';
import 'package:now/wedgets/vertical_categories_list%20.dart';

class VerticalCategoriesListBuilder extends StatefulWidget {
  const VerticalCategoriesListBuilder({super.key, required this.category});
  final String category;
  @override
  State<VerticalCategoriesListBuilder> createState() =>
      _VerticalCategoriesListBuilderState();
}

class _VerticalCategoriesListBuilderState
    extends State<VerticalCategoriesListBuilder> {
  var future;
  @override
  initState() {
    super.initState();
    future = NewsService(Dio()).getNews(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<VerticalCategoryModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return SliverToBoxAdapter(
            child: const Center(child: Text('Error getting news')),
          );
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SliverToBoxAdapter(
            child: Center(child: CircularProgressIndicator(color: Colors.amber)),
          );
        }
        if (snapshot.hasData) {
          if (snapshot.data!.isEmpty) {
            return SliverToBoxAdapter(
              child: Center(child: Text('No data available')),
            );
          }
          return VerticalCategoriesListView(
            verticalCategories: snapshot.data!,
          );
        }
        return const SliverToBoxAdapter(
          child: Center(child: Text('No data available')),
        );
      },
    );
  }
}
