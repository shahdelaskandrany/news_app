import 'package:flutter/cupertino.dart';
import 'package:news_app/modules/home/widgets/article_item_widget.dart';

import '../../../network/api_requests.dart';
import '../model/Articles_List_Data.dart';
import '../model/source_data.dart';

class ArticlesListView extends StatelessWidget {
  final SourceData sourceData;

  const ArticlesListView({super.key, required this.sourceData});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FutureBuilder(
        future: ApiRequests.getArticles(sourceData.id),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const SizedBox.shrink();
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const SizedBox.shrink();
          }
          List<Articles>articlesList=snapshot.data??[];
          return ListView.separated(itemBuilder: (context, index) {
            return ArticleItemWidget(articles: articlesList[index]);
          },
              separatorBuilder:(context, index){return SizedBox(height: 16,);},
              itemCount:articlesList.length);
        },
      ),
    );
  }
}
