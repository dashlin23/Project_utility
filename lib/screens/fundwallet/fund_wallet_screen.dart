import 'package:flutter/material.dart';
import 'package:vel_ora/screens/fundwallet/payment_preview_screen.dart';
import '../../core/constant/constants.dart';
import '../../size_config.dart';
import '../../widgets/widget_helper.dart';

class FundWalletScreen extends StatefulWidget {
  const FundWalletScreen({super.key});

  static String routeName = "/fundWallet";

  @override
  State<FundWalletScreen> createState() => _FundWalletScreenState();
}

class _FundWalletScreenState extends State<FundWalletScreen> {
  final TextEditingController amountController = TextEditingController();

  int selectedAmount = 0;

  final List<int> quickAmounts = [500, 1000, 2000, 5000, 10000, 20000];

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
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
                    "Fund Wallet",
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
                  gradient: kPrimaryGradient,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Current Balance",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: getProportionateScreenWidth(14),
                      ),
                    ),
                    SizedBox(height: getProportionateScreenHeight(10)),
                    Text(
                      "₦0.00",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: getProportionateScreenWidth(30),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Enter Amount",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(14)),
              WidgetHelper().buildTextField(
                placeHolder:"₦ Enter amount",
                controller: amountController,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: getProportionateScreenHeight(26)),
              Text(
                "Quick Amount",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              Wrap(
                spacing: getProportionateScreenWidth(12),
                runSpacing: getProportionateScreenHeight(12),
                children: quickAmounts.map((amount) {
                  final bool isSelected = selectedAmount == amount;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAmount = amount;
                        amountController.text = amount.toString();
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: EdgeInsets.symmetric(
                        horizontal: getProportionateScreenWidth(20),
                        vertical: getProportionateScreenHeight(12),
                      ),
                      decoration: BoxDecoration(
                        gradient: isSelected ? kPrimaryGradient : null,
                        color: isSelected ? null : kCardColor,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isSelected
                              ? Colors.transparent
                              : kCardBorderColor,
                        ),
                      ),
                      child: Text(
                        "₦$amount",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: getProportionateScreenWidth(13),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: getProportionateScreenHeight(40)),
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
                    if (amountController.text.isEmpty) return;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            PaymentPreviewScreen(amount: amountController.text),
                      ),
                    );
                  },
                  child: Text(
                    "Continue",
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
