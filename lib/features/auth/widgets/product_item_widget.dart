import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:e_commerce/widgets/space_widgets.dart.dart';
import 'package:flutter/material.dart';

class ProductItemWidget extends StatelessWidget {
  final String title;
  final String price;
  final Function()? onTap;
  const ProductItemWidget({
    super.key,
    required this.title,
    required this.price,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Container(width: 150, height: 150, color: Colors.red),
            ),
            HightSpaceWidgets(height: 8),
            Text(title, style: AppStyles.black15BoldStyle),
            HightSpaceWidgets(height: 8),
            Text(price, style: AppStyles.black15BoldStyle),
            
          ],
        ),
      ),
    );
  }
}
