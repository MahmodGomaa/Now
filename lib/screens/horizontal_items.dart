import 'package:flutter/material.dart';
import 'package:now/models/constants.dart';
import 'package:now/screens/card_screen.dart';

class HorizontalItems extends StatelessWidget {
  const HorizontalItems({super.key, required this.horizontalcategory});

  final HorizontalCategoryModel horizontalcategory;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return CardScreen(category: horizontalcategory.name);
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 8.0),
        child: Container(
          height: 120,
          width: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(36),
            image: DecorationImage(image: AssetImage(horizontalcategory.image)),
          ),

          child: Center(
            child: Text(
              horizontalcategory.name,
              style: const TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),
        ),
      ),
    );
  }
}
