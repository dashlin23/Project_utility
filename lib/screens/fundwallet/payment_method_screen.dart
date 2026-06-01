import 'package:flutter/material.dart';
import '../../core/constant/constants.dart';
import '../../size_config.dart';
import 'bank_transfer_screen.dart';
import 'payment_success_screen.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key, required this.amount});

  static String routeName = "/paymentMethod";

  final String amount;

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  int selectedMethod = 0;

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
                    "Payment Method",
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
                      "Funding Amount",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: getProportionateScreenWidth(14),
                      ),
                    ),
                    SizedBox(height: getProportionateScreenHeight(10)),
                    Text(
                      "₦${widget.amount}",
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
                "Choose Payment Method",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(18)),
              _methodTile(
                index: 0,
                icon: Icons.account_balance_rounded,
                title: "Bank Transfer",
                subtitle: "Transfer directly to account",
              ),
              _methodTile(
                index: 1,
                icon: Icons.credit_card_rounded,
                title: "Card Payment",
                subtitle: "Pay securely with your card",
              ),
              _methodTile(
                index: 2,
                icon: Icons.phone_android_rounded,
                title: "USSD",
                subtitle: "Pay using your bank USSD",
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
                    if (selectedMethod == 0) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              BankTransferScreen(amount: widget.amount),
                        ),
                      );
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              PaymentSuccessScreen(amount: widget.amount),
                        ),
                      );
                    }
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

  Widget _methodTile({
    required int index,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    final bool isSelected = selectedMethod == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedMethod = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        margin: EdgeInsets.only(bottom: getProportionateScreenHeight(16)),
        padding: EdgeInsets.all(getProportionateScreenWidth(18)),
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: isSelected ? kPrimaryColor : kCardBorderColor,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              height: getProportionateScreenWidth(48),
              width: getProportionateScreenWidth(48),
              decoration: BoxDecoration(
                color: kPrimaryColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: kPrimaryColor),
            ),
            SizedBox(width: getProportionateScreenWidth(14)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: kTextColor,
                      fontSize: getProportionateScreenWidth(15),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: getProportionateScreenHeight(4)),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: kSubTextColor,
                      fontSize: getProportionateScreenWidth(12),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_off_rounded,
              color: isSelected ? kPrimaryColor : kSubTextColor,
            ),
          ],
        ),
      ),
    );
  }
}
