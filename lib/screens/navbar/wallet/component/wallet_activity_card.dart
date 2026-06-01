import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';

class WalletActivityCard extends StatelessWidget {
  const WalletActivityCard({
    super.key,
    required this.activity,
  });

  final Map<String, dynamic> activity;

  @override
  Widget build(BuildContext context) {
    final DateTime date = activity["date"];
    final bool isSuccessful = activity["status"] == "Successful";
    return Container(
      padding: EdgeInsets.all(getProportionateScreenWidth(12)),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kCardBorderColor),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(getProportionateScreenWidth(12)),
            decoration: BoxDecoration(
              color: kPrimaryColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              activity["icon"],
              color: kPrimaryColor,
              size: getProportionateScreenWidth(22),
            ),
          ),
          SizedBox(width: getProportionateScreenWidth(14)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity["title"],
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: getProportionateScreenWidth(15),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(4)),
                Text(
                  DateFormat("EEE, MMM d • h:mm a").format(date),
                  style: TextStyle(
                    color: kSubTextColor,
                    fontSize: getProportionateScreenWidth(12),
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(7)),
                Row(
                  children: [
                    Text(
                      activity["method"],
                      style: TextStyle(
                        color: kSubTextColor,
                        fontSize: getProportionateScreenWidth(12),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isSuccessful
                            ? Colors.green.withOpacity(0.12)
                            : Colors.orange.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        activity["status"],
                        style: TextStyle(
                          color: isSuccessful
                              ? Colors.greenAccent
                              : Colors.orangeAccent,
                          fontSize: getProportionateScreenWidth(11),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(width: getProportionateScreenWidth(8)),
          Text(
            activity["amount"],
            style: TextStyle(
              color: Colors.greenAccent,
              fontSize: getProportionateScreenWidth(14),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}