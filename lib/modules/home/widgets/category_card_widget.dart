import 'package:flutter/material.dart';
import 'package:news_app/modules/home/model/category_data_model.dart';

class CategoryCardWidget extends StatelessWidget {
  final int index;
  final CategoryDataModel categoryDataModel;
  final Function onTap;
  const CategoryCardWidget({super.key,required this.onTap, required this.categoryDataModel, required this.index});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    return Container(
     padding: EdgeInsets.all(16),
      height: 220,
      width: double.infinity,
     alignment:index%2==0 ?Alignment.bottomRight :Alignment.bottomLeft,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: AssetImage(categoryDataModel.image),
          fit: BoxFit.fill,
        ),
      ),

      child: GestureDetector(onTap: (){onTap(categoryDataModel);},
        child: Container(height: 55,
          width: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(50),
            color: Colors.white54,
          ),
          child: Directionality(
            textDirection:index%2==0? TextDirection.ltr:TextDirection.rtl,
            child: Row(mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text('View All', style: theme.textTheme.headlineSmall),
                ),
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.arrow_forward_ios),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
