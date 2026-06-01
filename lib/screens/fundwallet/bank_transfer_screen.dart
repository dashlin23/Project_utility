import 'package:flutter/material.dart';
import '../../core/constant/constants.dart';
import '../../size_config.dart';
import 'payment_success_screen.dart';

class BankTransferScreen extends StatelessWidget {
  const BankTransferScreen({super.key, required this.amount});

  final String amount;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      height: getProportionateScreenWidth(44),
                      width: getProportionateScreenWidth(44),
                      decoration: BoxDecoration(
                        color: kCardColor,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: kCardBorderColor),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: kTextColor,
                        size: 18,
                      ),
                    ),
                  ),
                  SizedBox(width: getProportionateScreenWidth(16)),
                  Text(
                    "Bank Transfer",
                    style: TextStyle(
                      color: kTextColor,
                      fontSize: getProportionateScreenWidth(24),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(getProportionateScreenWidth(22)),
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: kCardBorderColor),
                ),
                child: Column(
                  children: [
                    _tile("Bank Name", "Moniepoint MFB"),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _tile("Account Number", "1029384756"),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _tile("Account Name", "VELORA / MARK"),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _tile("Amount", "₦$amount"),
                  ],
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(24)),
              Container(
                padding: EdgeInsets.all(getProportionateScreenWidth(18)),
                decoration: BoxDecoration(
                  color: kPrimaryColor.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info_outline_rounded,
                      color: kPrimaryColor,
                    ),
                    SizedBox(width: getProportionateScreenWidth(12)),
                    Expanded(
                      child: Text(
                        "Transfer will reflect automatically once payment is completed.",
                        style: TextStyle(
                          color: kSubTextColor,
                          fontSize: getProportionateScreenWidth(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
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
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PaymentSuccessScreen(amount: amount),
                      ),
                    );
                  },
                  child: Text(
                    "I Have Paid",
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

  Widget _tile(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            color: kSubTextColor,
            fontSize: getProportionateScreenWidth(13),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            color: kTextColor,
            fontSize: getProportionateScreenWidth(15),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
