import 'package:e_commerce/core/styling/app_colors.dart';
import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:e_commerce/widgets/primay_button_widget.dart';
import 'package:e_commerce/widgets/space_widgets.dart.dart';
import 'package:flutter/material.dart';

class ProductSecreen extends StatelessWidget {
  const ProductSecreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColore.whiteColor,
        elevation: 0.4,
        title: Text(
          "details",
          style: AppStyles.black18BoldStyle.copyWith(fontSize: 25),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 35),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 341,
                    height: 368,
                    decoration: BoxDecoration(
                      color: AppColore.primaryColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  HightSpaceWidgets(height: 10),
                  Text(
                    "Fit Polo T Shirt",
                    textAlign: TextAlign.left,
                    style: AppStyles.black18BoldStyle.copyWith(fontSize: 25),
                  ),
                  HightSpaceWidgets(height: 13),
                  Row(
                    children: [
                      Icon(Icons.star, color: Color(0xffFFA928)),
                      Text(
                        "4.0/5 ",
                        style: AppStyles.blackw500.copyWith(
                          decoration: TextDecoration.underline,
                        ),
                      ),
                      Text("(45 reviews)", style: AppStyles.grey12MediumStyle),
                    ],
                  ),
                  HightSpaceWidgets(height: 15),

                  Text(
                    "Blue T Shirt . Good for All Men and Suits for All of Them.Blue T Shirt . Good for All Men and Suits for All of Them",
                    style: AppStyles.grey12MediumStyle,
                  ),
                  HightSpaceWidgets(height: 120),
                ],
              ),
            ),
          ),
          HightSpaceWidgets(height: 30),
          Positioned(
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 30),
              color: AppColore.whiteColor,
              width: MediaQuery.of(context).size.width,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Divider(),
                  HightSpaceWidgets(height: 15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Price", style: AppStyles.grey12MediumStyle),
                          Text(
                            "1120\$",
                            style: AppStyles.black15BoldStyle.copyWith(
                              fontSize: 24,
                            ),
                          ),
                        ],
                      ),
                      WidthSpaceWidgets(width: 10),
                      PrimayButtonWidget(
                        width: 190,
                        height: 50,
                        buttonText: "Add to Cart",
                        onPressed: () {},
                        icon: Icon(
                          Icons.shopping_cart,
                          color: AppColore.whiteColor,
                          size: 24,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          HightSpaceWidgets(height: 30),
        ],
      ),
    );
  }
}
