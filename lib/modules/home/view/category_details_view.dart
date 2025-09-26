import 'package:flutter/material.dart';
import 'package:news_app/core/constants/app_colors.dart';
import 'package:news_app/modules/home/model/source_data.dart';
import 'package:news_app/modules/home/widgets/tabbar_item_widget.dart';
import 'package:news_app/network/api_requests.dart';

import '../model/category_data_model.dart';
import 'articles_list_view.dart';

class CategoryDetailsView extends StatefulWidget {
  final CategoryDataModel categoryDataModel;

  const CategoryDetailsView({super.key, required this.categoryDataModel});

  @override
  State<CategoryDetailsView> createState() => _CategoryDetailsViewState();
}

class _CategoryDetailsViewState extends State<CategoryDetailsView> {
  int selectedIndex = 0; // active tab index

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SourceData>>(
      future: ApiRequests.getSources(widget.categoryDataModel.id),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(child: Text("Error loading data: ${snapshot.error}"));
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        List<SourceData> sourcesList = snapshot.data ?? [];

        if (sourcesList.isEmpty) {
          return const Center(
            child: Text(
              "No sources available in this category.",
              style: TextStyle(fontSize: 16),
            ),
          );
        }

        return Column(
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(sourcesList.length, (index) {
                  final element = sourcesList[index];
                  final isSelected = selectedIndex == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedIndex = index;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),

                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Custom tab item
                          TabBarItemWidget(
                            sourceData: element,
                            isSelected: isSelected,
                          ),
                          Container(
                            height: 3,
                            width: 30,
                            margin: const EdgeInsets.only(top: 4),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.generalTextColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(1.5),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ArticlesListView(
                sourceData: sourcesList[selectedIndex],
              ),
            ),
          ],
        );
      },
    );
  }
}
