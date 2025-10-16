import 'package:e_commerce/core/routing/app_routes.dart';
import 'package:e_commerce/core/styling/app_colors.dart';
import 'package:e_commerce/core/styling/app_styles.dart';
import 'package:e_commerce/widgets/primay_button_widget.dart';
import 'package:e_commerce/widgets/space_widgets.dart.dart';
import 'package:e_commerce/widgets/text_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  bool isPassword = true;
  bool isPasswordConfirm = true;

  late TextEditingController userNameController;
  late TextEditingController confirmPassword;
  late TextEditingController password;
  late TextEditingController fullNameController;

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    fullNameController = TextEditingController();
    confirmPassword = TextEditingController();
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
                    "Create New account",
                    style: AppStyles.primaryHeadLinesStyle,
                  ),
                ),
                HightSpaceWidgets(height: 5),
                Text(
                  "Let’s create your account.",
                  style: AppStyles.subtitlesStyles,
                ),
                HightSpaceWidgets(height: 32),
                Text("Full Name", style: AppStyles.black15BoldStyle),
                TextFieldWidget(
                  hintText: "Enter your Full Name",
                  controller: fullNameController,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Enter your Email";
                    }
                    return null;
                  },
                ),

                HightSpaceWidgets(height: 15),
                Text("User Name", style: AppStyles.black15BoldStyle),
                TextFieldWidget(
                  hintText: "Enter your User Name",
                  controller: userNameController,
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
                HightSpaceWidgets(height: 15),
                Text("Confirm Password", style: AppStyles.black15BoldStyle),

                TextFieldWidget(
                  isPassword: isPasswordConfirm,
                  controller: confirmPassword,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "Confirm Password";
                    }
                    if (value.length < 8) {
                      return "Password must be at least 8 Characters";
                    }
                  },
                  hintText: "Confirm Password",
                  suffixTcon: IconButton(
                    onPressed: () {
                      setState(() {
                        isPasswordConfirm = !isPasswordConfirm;
                      });
                    },
                    icon: Icon(
                      Icons.remove_red_eye,
                      color: AppColore.greyColor,
                      size: 20,
                    ),
                  ),
                ),

                HightSpaceWidgets(height: 28),
                PrimayButtonWidget(
                  buttonText: "Create Account",
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      print(userNameController.text);
                      print(password.text);
                      // GoRouter.of(
                      //   context,
                      // ).pushNamed(AppRoutes.veriftyOtpScreen);
                    }
                    ;
                  },
                ),

                HightSpaceWidgets(height: 22),
                Spacer(),
                Center(
                  child: GestureDetector(
                    onTap: () {
                      context.pop();
                      // context.pushNamed(AppRoutes.loginScreem);
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "Do you have Account?",
                        style: AppStyles.black15BoldStyle.copyWith(
                          color: AppColore.primaryColor,
                        ),
                        children: [
                          TextSpan(
                            text: "Login",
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
