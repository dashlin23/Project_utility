import 'package:flutter/material.dart';
import '../../core/constant/constants.dart';
import '../../size_config.dart';
import '../../widgets/widget_helper.dart';
import 'login.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  static String routeName = "/register";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: getProportionateScreenWidth(24),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: getProportionateScreenHeight(40)),
                Text(
                  "Create Account",
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: getProportionateScreenWidth(32),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(8)),
                Text(
                  "Sign up and start paying bills easily.",
                  style: TextStyle(
                    color: kSubTextColor,
                    fontSize: getProportionateScreenWidth(15),
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(36)),
                WidgetHelper().buildTextField(
                  label: "Full Name",
                  placeHolder: "Enter your full name",
                ),
                SizedBox(height: getProportionateScreenHeight(18)),
                WidgetHelper().buildTextField(
                  label: "Email",
                  placeHolder: "Enter your email",
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: getProportionateScreenHeight(18)),
                WidgetHelper().buildTextField(
                  label: "Phone Number",
                  placeHolder: "Enter your phone number",
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: getProportionateScreenHeight(18)),
                WidgetHelper().buildTextField(
                  label: "Password",
                  placeHolder: "Create password",
                ),
                SizedBox(height: getProportionateScreenHeight(30)),
                SizedBox(
                  width: double.infinity,
                  height: getProportionateScreenHeight(56),
                  child: WidgetHelper().buildModernButtonWithIcon(
                    text: "Register",
                    svgName: "add.svg",
                    color: kPrimaryColor,
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        LoginScreen.routeName,
                      );
                    },
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(24)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(
                        color: kSubTextColor,
                        fontSize: getProportionateScreenWidth(14),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(
                          context,
                          LoginScreen.routeName,
                        );
                      },
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontSize: getProportionateScreenWidth(14),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}