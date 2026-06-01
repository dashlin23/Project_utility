import 'package:flutter/material.dart';
import '../../../core/constant/constants.dart';
import '../../../size_config.dart';
import '../airtime/airtime_pin_screen.dart';
import '../component/widgets/continue_button.dart';
import '../component/widgets/transaction_header.dart';

class CablePreviewScreen extends StatelessWidget {
  const CablePreviewScreen({
    super.key,
    required this.provider,
    required this.smartcard,
    required this.plan,
    required this.amount,
  });

  final String provider;
  final String smartcard;
  final String plan;
  final String amount;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            children: [
              const TransactionHeader(title: "Transaction Preview"),
              SizedBox(height: getProportionateScreenHeight(40)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(getProportionateScreenWidth(24)),
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: kCardBorderColor),
                ),
                child: Column(
                  children: [
                    _tile("Provider", provider),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _tile("Smartcard", smartcard),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _tile("Package", plan),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _tile("Amount", amount),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _tile("Fee", "₦0"),
                  ],
                ),
              ),
              const Spacer(),
              ContinueButton(
                text: "Confirm",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AirtimePinScreen(amount: amount),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: kSubTextColor,
            fontSize: getProportionateScreenWidth(14),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: Colors.white,
            fontSize: getProportionateScreenWidth(15),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
