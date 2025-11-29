import 'package:flutter/material.dart';
import 'package:news_app/presentaion/news_screen/widgets/news_card.dart';

import '../../api/model/resonse/articles/Articles.dart';
class ArticlesListWidget extends StatelessWidget {
  List<Article> articles;
  ArticlesListWidget(this.articles,{super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: (context, index) {
        var article = articles[index];
        return NewsCard(articleModel: article);
      },
      separatorBuilder: (context, index) => SizedBox(height: 16),
      itemCount: articles.length,
    );
  }
}
