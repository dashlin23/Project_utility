

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:vel_ora/core/constant/constants.dart';
import 'package:vel_ora/screens/auth/register.dart';
import 'package:vel_ora/size_config.dart';
import 'package:vel_ora/widgets/widget_helper.dart';

import '../navbar/dashboard/home_screen.dart';


class LoginScreen extends StatelessWidget{
  const LoginScreen({super.key});

  static String routeName = "/login";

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
                  SizedBox(height: getProportionateScreenHeight(60)),
                  Text(
                    "Welcome Back",
                    style: TextStyle(
                      color: kTextColor,
                      fontSize: getProportionateScreenWidth(32),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: getProportionateScreenHeight(8)),
                  Text(
                    "Login in with your email and password\nto access your dashboard.",                    style: TextStyle(
                      color: kSubTextColor,
                      fontSize: getProportionateScreenWidth(15),
                    ),
                  ),
                  SizedBox(height: getProportionateScreenHeight(40)),
                  WidgetHelper().buildTextField(
                    label: "Email",
                    placeHolder:"Enter your email",
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: getProportionateScreenHeight(20)),
                  WidgetHelper().buildTextField(
                    label: "Password",
                    placeHolder: "Enter your password",
                  ),
                  SizedBox(height: getProportionateScreenHeight(30)),
                  SizedBox(
                    width: double.infinity,
                    height: getProportionateScreenHeight(56),
                    child: WidgetHelper().buildModernButtonWithIcon(
                      text: "Login",
                      svgName: "lock.svg",
                      color: kPrimaryColor,
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                          context,
                          DashboardScreen.routeName,
                        );
                      },
                    ),
                  ),
                  SizedBox(height: getProportionateScreenHeight(24)),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account?",
                        style: TextStyle(
                          color: kSubTextColor,
                          fontSize: getProportionateScreenWidth(14),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, RegisterScreen.routeName);
                        },
                        child: Text(
                          "Register",
                          style: TextStyle(
                            color: kPrimaryColor,
                            fontSize: getProportionateScreenWidth(14),
                            fontWeight: FontWeight.bold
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