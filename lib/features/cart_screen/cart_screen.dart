import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:e_commerce/features/cart_screen/widgets/cart_item_widget.dart';
import 'package:e_commerce/features/cart_screen/widgets/title_price_widget.dart';
import 'package:e_commerce/widgets/space_widgets.dart.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        leading: Container(),
        title: Text(
          "My Cart",
          style: AppStyles.black18BoldStyle.copyWith(fontSize: 25),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CartItemWidget(),
              CartItemWidget(),
              CartItemWidget(),
              CartItemWidget(),
              HightSpaceWidgets(height: 46),
              TitlePriceWidget(title: "Sub-total", price: "\$5,870"),
              TitlePriceWidget(title: "VAT (%)", price: "\$5,870"),
              TitlePriceWidget(title: "Shipping fee", price: "\$ 80"),
              Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Total",
                    style: AppStyles.black15BoldStyle.copyWith(fontSize: 14),
                  ),
                  Text(
                    "\$5,950",
                    style: AppStyles.black15BoldStyle.copyWith(fontSize: 14),
                  ),
                ],
              ),
              HightSpaceWidgets(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
