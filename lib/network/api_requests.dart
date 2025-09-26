import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/modules/home/model/Articles_List_Data.dart';
import 'package:news_app/network/api_constant.dart';
import 'package:news_app/network/end_points.dart';

import '../modules/home/model/source_data.dart';

class ApiRequests {
 static Future<List<SourceData>> getSources(String categoryId) async {
    Map<String, String> queryParameters = {
      'apiKey': ApiConstant.apiKey,
      'category': categoryId,
    };

    final http.Response response = await http.get(
      Uri.https(ApiConstant.baseUrl, EndPoints.getSources, queryParameters),
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      SourcesListData sourcesListData = SourcesListData.fromJson(data);
      return sourcesListData.sources;
    } else {
      throw Exception('Failed to load data');
    }
  }
 static Future<List<Articles>> getArticles(String sourcesId) async {
   Map<String, String> queryParameters = {
     'apiKey': ApiConstant.apiKey,
     'sources': sourcesId,
   };

   final http.Response response = await http.get(
     Uri.https(ApiConstant.baseUrl, EndPoints.getArticles, queryParameters),
   );

   if (response.statusCode == 200) {
     var data = jsonDecode(response.body);
    ArticlesListData articlesListData = ArticlesListData.fromJson(data);
    return articlesListData.articles ??[];
   } else {
     throw Exception('Failed to load data');
   }
 }
 static Future<ArticlesListData> searchArticles({required String searchQuery,required int pageNumber}) async {
   Map<String, String> queryParameters = {
     'apiKey': ApiConstant.apiKey,
     'q':searchQuery,
     'page': pageNumber.toString(),
     'pageSize':'10'

   };

   final http.Response response = await http.get(
     Uri.https(ApiConstant.baseUrl, EndPoints.getArticles, queryParameters),
   );

   if (response.statusCode == 200) {
     var data = jsonDecode(response.body);
     ArticlesListData articlesListData = ArticlesListData.fromJson(data);
     return articlesListData;
   } else {
     throw Exception('Failed to load data');
   }
 }



}
