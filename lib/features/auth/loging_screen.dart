import 'package:e_commerce/core/routing/app_routes.dart';
import 'package:e_commerce/core/styling/app_colors.dart';
import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:e_commerce/widgets/primay_button_widget.dart';
import 'package:e_commerce/widgets/space_widgets.dart.dart';
import 'package:e_commerce/widgets/text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  bool isPassword = true;
  late TextEditingController emailController;
  late TextEditingController password;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    password = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 22),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //  IconNavWidget(),
                HightSpaceWidgets(height: 50),
                SizedBox(
                  width: 335,
                  child: Text(
                    "Login to your account",
                    style: AppStyles.primaryHeadLinesStyle,
                  ),
                ),
                HightSpaceWidgets(height: 5),
                Text(
                  "It’s great to see you again.",
                  style: AppStyles.subtitlesStyles,
                ),
                HightSpaceWidgets(height: 32),
                Text("User Name", style: AppStyles.black15BoldStyle),
                TextFieldWidget(
                  hintText: "Enter your User Name",
                  controller: emailController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter your Email";
                    }
                    return null;
                  },
                ),
                HightSpaceWidgets(height: 15),
                Text("Password", style: AppStyles.black15BoldStyle),

                TextFieldWidget(
                  isPassword: isPassword,
                  controller: password,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter your Password";
                    }
                    if (value.length < 8) {
                      return "Password must be at least 8 Characters";
                    }
                  },
                  hintText: "Enter your Password",
                  suffixTcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isPassword = !isPassword;
                      });
                    },
                    icon: Icon(
                      Icons.remove_red_eye,
                      color: AppColore.greyColor,
                      size: 20,
                    ),
                  ),
                ),
                HightSpaceWidgets(height: 50),
                PrimayButtonWidget(
                  buttonText: "Login",
                  onPressed: () {
                    // if (formKey.currentState!.validate()) {
                    //   print(emailController.text);
                    //   print(password.text);
                    // }
                    GoRouter.of(context).pushNamed(AppRoutes.mainScreen);

                    ;
                  },
                ),
                HightSpaceWidgets(height: 22),
                Spacer(),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      context.pushNamed(AppRoutes.registerScreen);
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "Don't Have An Account?",
                        style: AppStyles.black15BoldStyle.copyWith(
                          color: AppColore.primaryColor,
                        ),
                        children: [
                          TextSpan(
                            text: "Join",
                            style: AppStyles.black15BoldStyle,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                HightSpaceWidgets(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
