import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:news_app/core/constants/app_colors.dart';
import 'package:news_app/modules/home/model/Articles_List_Data.dart';
import 'package:news_app/modules/home/widgets/article_item_widget.dart';
import 'package:news_app/network/api_requests.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController searchController = TextEditingController();
  ScrollController scrollController = ScrollController();
  List<Articles> articles = [];
  int maxResults = 0;
  int currentPage = 1;
  String? errorMassage = '';

  @override
  void initState() {
    // TODO: implement initState
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        if (searchController.text.isNotEmpty &&
            (maxResults > articles.length)) {
          _search();
        }
      }
    });
    }

        @override
        Widget build(BuildContext context)
    {
      return Scaffold(
        body: CustomScrollView(
          controller: scrollController,
          slivers: [
            SliverAppBar(
              backgroundColor: AppColors.scaffoldBackgroundColor,
              leading: SizedBox.shrink(),
              leadingWidth: 0,
              floating: true,
              toolbarHeight: 80,
              title: TextFormField(
                controller: searchController,
                onFieldSubmitted: (value) {
                  currentPage = 1;
                  maxResults = 0;
                  _search();
                },
                decoration: InputDecoration(
                  hintText: 'Search',
                  prefixIcon: Icon(
                    Icons.search_outlined,
                    color: AppColors.generalTextColor,
                  ),
                  suffixIcon: InkWell(
                    onTap: (){Navigator.pop(context);},
                    child: Icon(
                      Icons.close,
                      color: AppColors.generalTextColor,
                    ),
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.generalTextColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.generalTextColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.generalTextColor),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: AppColors.generalTextColor),
                  ),
                ),
              ),
            ),
            if (articles.isEmpty && errorMassage == null)
              SliverToBoxAdapter(
                child: Lottie.asset(
                  "assets/animations/Empty Box Animation.json",
                  fit: BoxFit.fill,
                ),
              ),
            if (errorMassage != null)
              SliverToBoxAdapter(
                child: Text(
                  errorMassage ?? '',
                  style: Theme
                      .of(context)
                      .textTheme
                      .titleLarge,
                ),
              ),
            if (articles.isNotEmpty)
              SliverList.separated(
                itemCount: articles.length < maxResults
                    ? articles.length + 1
                    : articles.length,
                itemBuilder: (context, index) {
                  if (index == articles.length) {
                    return Center(child: CircularProgressIndicator());
                  }
                  else {
                    return
                      ArticleItemWidget(articles: articles[index]);
                  }
                },
                separatorBuilder: (context, index) => SizedBox(height: 16),
              ),
          ],
        ),
      );
    }

    void _search() async {
      errorMassage = '';
      try {
        var response = await ApiRequests.searchArticles(
          searchQuery: searchController.text,
          pageNumber: currentPage,
        );
        articles.addAll( response.articles ?? []);
        maxResults = response.totalResults?.toInt() ?? 0;
        currentPage++;
        print(currentPage);
      } catch (e) {
        errorMassage = e.toString();
      }
      setState(() {});
    }
  }
