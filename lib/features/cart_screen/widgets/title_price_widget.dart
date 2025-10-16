import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:e_commerce/widgets/space_widgets.dart.dart';
import 'package:flutter/material.dart';

class TitlePriceWidget extends StatelessWidget {
  final String title;
  final String price;
  const TitlePriceWidget({super.key, required this.title, required this.price});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Text(title, style: AppStyles.grey12MediumStyle),
          Spacer(),
          Text(price, style: AppStyles.black15BoldStyle),
        ],
      ),
    );
  }
}
