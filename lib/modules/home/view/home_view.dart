import 'package:flutter/material.dart';
import 'package:news_app/core/routes/Page_Routes_Name.dart';
import 'package:news_app/modules/home/model/view_model/home_view_model.dart';
import 'package:news_app/modules/home/widgets/category_card_widget.dart';
import 'package:provider/provider.dart';

import 'category_details_view.dart';
import 'custom_drawer.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    return ChangeNotifierProvider(
      create: (BuildContext context) =>HomeViewModel() ,
      child: Consumer<HomeViewModel>(
        builder: (BuildContext context, provider, Widget? child) { return Scaffold(
          appBar: AppBar(
            title: Center(
              child: Text(
                provider.selectedCategory == null ? 'Home' : provider.selectedCategory!.title,
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: InkWell(onTap: (){
                  Navigator.pushNamed(context, PageRoutesName.search);
                },
                    child: Icon(Icons.search, size: 30)),
              ),
            ],
          ),
          drawer: CustomDrawer(onTap: (){setState(() {
            provider.onCategoryClick();
          });
          Navigator.pop(context);},),
          body: provider.selectedCategory == null
              ? Padding(
            padding: const EdgeInsets.all(8.0),
            child: SingleChildScrollView(
              physics: ClampingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 20),
                  Text(
                    'Good Morning\n Here is Some News For You',
                    style: theme.textTheme.headlineSmall,
                  ),
                  SizedBox(height: 15),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (BuildContext context, int index) {
                      return CategoryCardWidget(
                        index: index,
                        categoryDataModel: provider.categories[index],
                        onTap: provider.onCategoryClick,
                      );
                    },
                    separatorBuilder: (BuildContext context, index) {
                      return SizedBox(height: 15);
                    },
                    itemCount:provider.categories.length,
                  ),
                ],
              ),
            ),
          )
              : CategoryDetailsView(categoryDataModel: provider.selectedCategory!,),
        );
           },
      ),
    );
  }


}
