import 'package:flutter/cupertino.dart';

import '../../../../core/constants/app_assets.dart';
import '../category_data_model.dart';

class HomeViewModel extends ChangeNotifier{
  CategoryDataModel? _selectedCategory;

  List<CategoryDataModel> categories = [
  CategoryDataModel(
    id: 'General',
    title: 'General',
    image: AppAssets.general,
  ),
  CategoryDataModel(
    id: 'Business',
    title: 'Business',
    image: AppAssets.business,
  ),
  CategoryDataModel(
    id: 'Entertainment',
    title: 'Entertainment',
    image: AppAssets.entertainment,
  ),
  CategoryDataModel(id: 'Health', title: 'Health', image: AppAssets.health),
  CategoryDataModel(
    id: 'Science',
    title: 'Science',
    image: AppAssets.science,
  ),
  CategoryDataModel(
    id: 'Technology',
    title: 'Technology',
    image: AppAssets.technology,
  ),
  CategoryDataModel(
    id: 'Sport',
    title: 'Sport',
    image: AppAssets.frameSportImg,
  ),
];
  CategoryDataModel?get selectedCategory=>_selectedCategory;
  void onCategoryClick([CategoryDataModel? categoryDataModel]) {
      _selectedCategory = categoryDataModel;
      notifyListeners();
  }
}