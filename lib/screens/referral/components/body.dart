import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constant/constants.dart';
import '../../../size_config.dart';
import 'referral_history_card.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  final String referralCode = "MARK2026";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: getProportionateScreenWidth(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: getProportionateScreenHeight(20)),

            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    height: getProportionateScreenWidth(42),
                    width: getProportionateScreenWidth(42),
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
                  "My Referral",
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: getProportionateScreenWidth(26),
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
                    "Your Referral Code",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: getProportionateScreenWidth(14),
                    ),
                  ),
                  SizedBox(height: getProportionateScreenHeight(10)),
                  Text(
                    referralCode,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: getProportionateScreenWidth(32),
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                  SizedBox(height: getProportionateScreenHeight(20)),
                  Row(
                    children: [
                      _actionButton(
                        icon: Icons.copy_rounded,
                        text: "Copy",
                        onTap: () {
                          Clipboard.setData(
                            ClipboardData(text: referralCode),
                          );

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Referral code copied"),
                            ),
                          );
                        },
                      ),
                      SizedBox(width: getProportionateScreenWidth(12)),
                      _actionButton(
                        icon: Icons.share_rounded,
                        text: "Share",
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: getProportionateScreenHeight(24)),

            Row(
              children: [
                Expanded(
                  child: _statCard("12", "Referrals"),
                ),
                SizedBox(width: getProportionateScreenWidth(14)),
                Expanded(
                  child: _statCard("₦4,500", "Earned"),
                ),
              ],
            ),

            SizedBox(height: getProportionateScreenHeight(28)),

            Text(
              "Referral History",
              style: TextStyle(
                color: kTextColor,
                fontSize: getProportionateScreenWidth(20),
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: getProportionateScreenHeight(16)),

            const ReferralHistoryCard(
              name: "John joined",
              amount: "₦250 earned",
              status: "Successful",
            ),
            const ReferralHistoryCard(
              name: "David joined",
              amount: "₦250 earned",
              status: "Successful",
            ),
            const ReferralHistoryCard(
              name: "Sarah joined",
              amount: "Pending",
              status: "Pending",
            ),
          ],
        ),
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: getProportionateScreenWidth(14),
          vertical: getProportionateScreenHeight(9),
        ),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 17),
            SizedBox(width: getProportionateScreenWidth(6)),
            Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontSize: getProportionateScreenWidth(12),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String value, String label) {
    return Container(
      padding: EdgeInsets.all(getProportionateScreenWidth(18)),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: kCardBorderColor),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: kTextColor,
              fontSize: getProportionateScreenWidth(22),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: getProportionateScreenHeight(6)),
          Text(
            label,
            style: TextStyle(
              color: kSubTextColor,
              fontSize: getProportionateScreenWidth(13),
            ),
          ),
        ],
      ),
    );
  }
}