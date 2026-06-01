import 'package:flutter/material.dart';

import '../../../core/constant/constants.dart';
import '../../../size_config.dart';

class ReferralHistoryCard extends StatelessWidget {
  const ReferralHistoryCard({
    super.key,
    required this.name,
    required this.amount,
    required this.status,
  });

  final String name;
  final String amount;
  final String status;

  @override
  Widget build(BuildContext context) {
    final bool isSuccess = status == "Successful";

    return Container(
      margin: EdgeInsets.only(
        bottom: getProportionateScreenHeight(14),
      ),
      padding: EdgeInsets.all(getProportionateScreenWidth(16)),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kCardBorderColor),
      ),
      child: Row(
        children: [
          Container(
            height: getProportionateScreenWidth(46),
            width: getProportionateScreenWidth(46),
            decoration: BoxDecoration(
              color: kPrimaryColor.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.people_alt_rounded,
              color: kPrimaryColor,
            ),
          ),
          SizedBox(width: getProportionateScreenWidth(14)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: getProportionateScreenWidth(15),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(4)),
                Text(
                  amount,
                  style: TextStyle(
                    color: kSubTextColor,
                    fontSize: getProportionateScreenWidth(12),
                  ),
                ),
              ],
            ),
          ),
          Text(
            status,
            style: TextStyle(
              color: isSuccess ? Colors.greenAccent : Colors.orangeAccent,
              fontSize: getProportionateScreenWidth(12),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}