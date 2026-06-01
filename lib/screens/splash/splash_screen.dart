import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/constant/constants.dart';
import '../../size_config.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  static String routeName = "/splash";
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const OnboardingScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: kPrimaryGradient),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: getProportionateScreenWidth(90),
              height: getProportionateScreenHeight(90),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.flash_on_rounded,
                color: Colors.white,
                size: getProportionateScreenWidth(45),
              ),
            ),
            SizedBox(height: getProportionateScreenHeight(24)),
            Text(
              appName,
              style: TextStyle(
                color: Colors.white,
                fontSize: getProportionateScreenWidth(34),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: getProportionateScreenHeight(8)),
            Text(
              'Smart Utility Payments',
              style: TextStyle(
                color: Colors.white70,
                fontSize: getProportionateScreenWidth(15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
