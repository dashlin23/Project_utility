import 'package:flutter/material.dart';
import '../../core/constant/constants.dart';
import '../../size_config.dart';
import '../navbar/dashboard/home_screen.dart';

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key, required this.amount});

  final String amount;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: getProportionateScreenWidth(120),
                width: getProportionateScreenWidth(120),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: kPrimaryGradient,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Colors.white,
                  size: 60,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Payment Successful",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(28),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(12)),
              Text(
                "₦$amount has been added to your wallet successfully.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: kSubTextColor,
                  fontSize: getProportionateScreenWidth(14),
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(50)),
              SizedBox(
                width: double.infinity,
                height: getProportionateScreenHeight(56),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      DashboardScreen.routeName,
                      (route) => false,
                    );
                  },
                  child: Text(
                    "Back To Dashboard",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: getProportionateScreenWidth(15),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
