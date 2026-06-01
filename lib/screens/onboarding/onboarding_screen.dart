import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/constant/constants.dart';
import '../../size_config.dart';
import '../../widgets/widget_helper.dart';
import '../auth/login.dart';

class OnboardingScreen extends StatelessWidget {
  static String routeName = "/onboarding";
  const OnboardingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(24),
          ),
          child: Column(
            children: [
              const Spacer(),
              SvgPicture.asset(
                'assets/svg/onboarding.svg',
                height: getProportionateScreenHeight(260),
              ),
              SizedBox(height: getProportionateScreenHeight(40)),
              Text(
                'Fast & Secure Payments',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(30),
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              Text(
                'Buy airtime, data, pay bills, and manage your transactions easily from one app.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: kSubTextColor,
                  fontSize: getProportionateScreenWidth(15),
                  height: 1.6,
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: getProportionateScreenHeight(56),
                child: WidgetHelper().buildModernButtonWithIcon(
                  text: 'Get Started',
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
            ],
          ),
        ),
      ),
    );
  }
}
