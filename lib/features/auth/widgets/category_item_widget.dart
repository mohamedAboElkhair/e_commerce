import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:flutter/material.dart';

class CategoryItemWidget extends StatelessWidget {
  final String categoryItemNmes;
  CategoryItemWidget({super.key, required this.categoryItemNmes});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(end: 8),
      child: Container(
        alignment: Alignment.bottomCenter,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 7),
        child: Text(categoryItemNmes, style: AppStyles.black15BoldStyle),
      ),
    );
  }
}
