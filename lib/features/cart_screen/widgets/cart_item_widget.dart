import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:e_commerce/widgets/space_widgets.dart.dart';
import 'package:flutter/material.dart';

class CartItemWidget extends StatelessWidget {
  const CartItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey, width: 0.5),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              width: 83,
              height: 79,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(9),
                color: Colors.grey,
              ),
            ),
            WidthSpaceWidgets(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Regular Fit Slogan",
                        style: AppStyles.black15BoldStyle,
                      ),
                      Spacer(),
                      Icon(Icons.delete, color: Colors.red),
                    ],
                  ),
                  Text("Size L", style: AppStyles.grey12MediumStyle),
                  HightSpaceWidgets(height: 15),
                  //Spacer(),
                  Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("\$ 1,190", style: AppStyles.black15BoldStyle),
                      Spacer(),
                      InkWell(
                        onTap: () {},
                        child: Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            //color: Colors.grey,
                            border: Border.all(color: Colors.grey, width: 0.5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.add_outlined, size: 20),
                        ),
                      ),
                      WidthSpaceWidgets(width: 8),
                      Text("2", style: AppStyles.black15BoldStyle),
                      WidthSpaceWidgets(width: 8),

                      InkWell(
                        onTap: () {},
                        child: Container(
                          width: 24,
                          height: 24,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            // color: Colors.grey,
                            border: Border.all(color: Colors.grey, width: 0.5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(Icons.remove, size: 20),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
