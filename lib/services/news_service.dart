// import 'package:cached_network_image/cached_network_image.dart';
import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';

import 'package:now/models/constants.dart';

class NewsService {
  NewsService(this.dio);
  final Dio dio;
  Future<List<VerticalCategoryModel>> getNews({
    required String category,
  }) async {
    return await Future.delayed(const Duration(seconds: 1), () async {
      try {
        var response = await dio.get(
          // onther link
          // 'https://newsdata.io/api/1/news?apikey=pub_f30414a5f7534cc29743d33e0d67bf8a&country=us&language=en&qInTitle=$category',
        
 'https://gnews.io/api/v4/top-headlines?category=general&apikey=4f8a1275a7881da7f62734e7bb8af893https://gnews.io/api/v4/top-headlines?category=$category&lang=en&country=us&max=20&apikey=4f8a1275a7881da7f62734e7bb8af893'
        );

        Map<String, dynamic> jsonData = response.data;

        List<dynamic> articles = jsonData['articles'];

        List<VerticalCategoryModel> articlesList = [];

        for (var article in articles) {
          VerticalCategoryModel articleModel = VerticalCategoryModel.fromJson(
            article,
          );
          articlesList.add(articleModel);
        }
        // print(articlesList);
        return articlesList;
      } catch (e) {
        print('Error fetching news: $e');
        return [];
      }
    });
  }
}
