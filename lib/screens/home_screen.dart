import 'package:flutter/material.dart';
import 'package:now/screens/vertical_categories_list_builder.dart';
import 'package:now/wedgets/horizontal_categories_list.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Key _refreshKey = UniqueKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Text(
                  'Now',
                  style: TextStyle(fontSize: 32, color: Colors.black),
                ),
              ),
              Text('News', style: TextStyle(fontSize: 32, color: Colors.amber)),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),

        child: RefreshIndicator(
          onRefresh: () async {
            _refreshKey = UniqueKey();
          },
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: CategoriesListView()),

              VerticalCategoriesListBuilder(category: 'general'),
            ],
          ),
        ),
      ),
    );
  }
}
