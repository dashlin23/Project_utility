import 'package:flutter/material.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';
import '../../history/history_screen.dart';

class RecentTransactionCard extends StatelessWidget {
  const RecentTransactionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(getProportionateScreenWidth(20)),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: kCardBorderColor),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Recent Transactions",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(18),
                  fontWeight: FontWeight.bold,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, HistoryScreen.routeName);
                },
                child: Text(
                  "View All",
                  style: TextStyle(
                    color: kPrimaryColor,
                    fontSize: getProportionateScreenWidth(14),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: getProportionateScreenHeight(22)),
          _transactionTile(
            icon: Icons.phone_rounded,
            title: "MTN Airtime",
            date: "Today • 09:12 AM",
            amount: "-₦500",
          ),
          Divider(color: Colors.white.withOpacity(0.06)),
          _transactionTile(
            icon: Icons.wifi_rounded,
            title: "Data Purchase",
            date: "Yesterday • 07:45 PM",
            amount: "-₦2,000",
          ),
          Divider(color: Colors.white.withOpacity(0.06)),
          _transactionTile(
            icon: Icons.flash_on_rounded,
            title: "Electricity Bill",
            date: "24 May • 11:20 AM",
            amount: "-₦5,000",
          ),
        ],
      ),
    );
  }

  Widget _transactionTile({
    required IconData icon,
    required String title,
    required String date,
    required String amount,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: getProportionateScreenHeight(10)),
      child: Row(
        children: [
          Container(
            height: getProportionateScreenWidth(48),
            width: getProportionateScreenWidth(48),
            decoration: BoxDecoration(
              color: kPrimaryColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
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
                    color: Colors.white,
                    fontSize: getProportionateScreenWidth(15),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(4)),
                Text(
                  date,
                  style: TextStyle(
                    color: kSubTextColor,
                    fontSize: getProportionateScreenWidth(12),
                  ),
                ),
              ],
            ),
          ),
          Text(
            amount,
            style: TextStyle(
              color: Colors.redAccent,
              fontSize: getProportionateScreenWidth(14),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
