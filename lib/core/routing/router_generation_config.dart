import 'package:e_commerce/core/routing/app_routes.dart';
import 'package:e_commerce/features/auth/loging_screen.dart';
import 'package:e_commerce/features/auth/register_screen.dart';
import 'package:e_commerce/features/cart_screen/cart_screen.dart';
import 'package:e_commerce/features/main_screen.dart/main_screen.dart';
import 'package:e_commerce/features/product_screen/product_secreen.dart';
import 'package:go_router/go_router.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.loginScreem,
    routes: [
      GoRoute(
        name: AppRoutes.loginScreem,
        path: AppRoutes.loginScreem,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: AppRoutes.registerScreen,
        path: AppRoutes.registerScreen,
        builder: (context, state) => RegisterScreen(),
      ),
      GoRoute(
        name: AppRoutes.mainScreen,
        path: AppRoutes.mainScreen,
        builder: (context, state) => MainScreen(),
      ),
      GoRoute(
        name: AppRoutes.productScreen,
        path: AppRoutes.productScreen,
        builder: (context, state) => ProductSecreen(),
      ),
    ],
  );
}
