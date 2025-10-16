import 'package:e_commerce/core/routing/app_routes.dart';
import 'package:e_commerce/core/styling/app_colors.dart';
import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:e_commerce/features/auth/widgets/category_item_widget.dart';
import 'package:e_commerce/features/auth/widgets/product_item_widget.dart';
import 'package:e_commerce/widgets/space_widgets.dart.dart';
import 'package:e_commerce/widgets/text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          HightSpaceWidgets(height: 28),
          SizedBox(
            width: 335,
            child: Text("Discover", style: AppStyles.primaryHeadLinesStyle),
          ),
          HightSpaceWidgets(height: 16),
          Row(
            children: [
              TextFieldWidget(width: 250, hintText: "Search for clothes..."),
              WidthSpaceWidgets(width: 9),
              Container(
                decoration: BoxDecoration(
                  color: AppColore.primaryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                width: 56,
                height: 50,
                child: Icon(Icons.search, color: Colors.white),
              ),
              HightSpaceWidgets(height: 16),
            ],
          ),
          HightSpaceWidgets(height: 20),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                HightSpaceWidgets(height: 35),
                CategoryItemWidget(categoryItemNmes: "Jeans"),
                CategoryItemWidget(categoryItemNmes: "Tshirts"),
                CategoryItemWidget(categoryItemNmes: "Tshirts"),
                CategoryItemWidget(categoryItemNmes: "Shoes"),
              ],
            ),
          ),
          HightSpaceWidgets(height: 16),
          Expanded(
            child: SizedBox(
              height: double.infinity,
              width: double.infinity,
              child: GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 16,
                  childAspectRatio: 0.75,
                ),
                children: [
                  ProductItemWidget(
                    title: "Shose",
                    price: "1100\$",
                    onTap: () {
                      context.pushNamed(AppRoutes.productScreen);
                    },
                  ),
                  ProductItemWidget(title: "Shose", price: "1000"),
                  ProductItemWidget(title: "Shose", price: "1000"),
                  ProductItemWidget(title: "Shose", price: "1000"),
                  ProductItemWidget(title: "Shose", price: "1000"),
                  ProductItemWidget(title: "Shose", price: "1000"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
