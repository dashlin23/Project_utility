import 'package:flutter/material.dart';
import 'package:vel_ora/screens/fundwallet/payment_method_screen.dart';
import '../../core/constant/constants.dart';
import '../../size_config.dart';

class PaymentPreviewScreen extends StatelessWidget {
  const PaymentPreviewScreen({super.key, required this.amount});

  static String routeName = "/paymentPreview";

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
                    "Payment Preview",
                    style: TextStyle(
                      color: kTextColor,
                      fontSize: getProportionateScreenWidth(24),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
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
                    _previewTile(title: "Amount", value: "₦$amount"),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _previewTile(title: "Transaction Fee", value: "₦0.00"),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _previewTile(title: "Payment Method", value: "Paystack"),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    Divider(color: Colors.white.withOpacity(0.08)),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    _previewTile(
                      title: "Total",
                      value: "₦$amount",
                      isBold: true,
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
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PaymentMethodScreen(amount: amount),
                      ),
                    );
                  },
                  child: Text(
                    "Pay Now",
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

  Widget _previewTile({
    required String title,
    required String value,
    bool isBold = false,
  }) {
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
            fontWeight: isBold ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
