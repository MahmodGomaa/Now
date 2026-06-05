import 'package:flutter/material.dart';
import 'package:now/models/constants.dart';
import 'package:now/screens/news_detail_screen.dart';
class VerticalItems extends StatelessWidget {
  const VerticalItems({super.key, required this.verticalCategory});
  final VerticalCategoryModel verticalCategory;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return NewsDetailScreen(article: verticalCategory);
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 2.0),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                verticalCategory.image,
                height: 350,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    'assets/NewsList/nullImage.jpg',
                    height: 350,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),

            SizedBox(height: 12),
            Text(
              verticalCategory.address,
              maxLines: 2,
              style: const TextStyle(color: Colors.black, fontSize: 26),
            ),

            Text(
              verticalCategory.description,
              maxLines: 3,
              style: const TextStyle(color: Colors.grey, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
