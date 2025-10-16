import 'package:e_commerce/core/styling/app_colors.dart';
import 'package:e_commerce/features/auth/home_Screen/home_screen.dart';
import 'package:e_commerce/features/cart_screen/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreen();
}

class _MainScreen extends State<MainScreen> {
  int currentIndex = 0;
  List<Widget> screens = [
    HomeScreen(),
    CartScreen(),
    Container(
      width: double.infinity,
      height: double.infinity,
      child: Text(''),
      color: Colors.blue,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SafeArea(child: screens[currentIndex]),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: AppColore.whiteColor,

          selectedItemColor: AppColore.primaryColor,
          unselectedItemColor: AppColore.greyColor,
          type: BottomNavigationBarType.fixed,
          onTap: (value) {
            setState(() {
              currentIndex = value;
            });
          },
          currentIndex: currentIndex,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home, size: 30),
              label: 'Home',
            ),

            BottomNavigationBarItem(
              icon: Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(shape: BoxShape.circle),
                child: Icon(Icons.shopping_cart, size: 30),
              ),
              label: 'Cart Shop',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person, size: 30),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}
