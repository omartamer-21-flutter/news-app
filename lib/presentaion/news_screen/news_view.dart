import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../api/ApiManager.dart';
import '../../data/models/category_model.dart';
import 'NewsSources.dart';
class NewsView extends StatelessWidget {
  CategoryModel category;
  NewsView(this.category,{super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(future: ApiManager.getInstance()
          .getNewsSources(category.id ?? ""), builder: (context, snapshot) {
        if(snapshot.connectionState == ConnectionState.waiting){
          return Center(child: CircularProgressIndicator(),);
        }
        if(snapshot.hasError){
          return Center(child: Text('Error'),);
        }
        var response = snapshot.data;

        return NewsSourcesWidget(response?.sources ?? []);

          },),
    );
  }
}
