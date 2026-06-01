import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';

class TransactionCard extends StatelessWidget {
  const TransactionCard({
    super.key,
    required this.transaction,
  });

  final Map<String, dynamic> transaction;

  @override
  Widget build(BuildContext context) {
    final bool isCredit = transaction["amount"].toString().startsWith("+");
    final DateTime date = transaction["date"];
    return Container(
      padding: EdgeInsets.all(getProportionateScreenWidth(12)),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kCardBorderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.16),
            blurRadius: 10,
            offset: const Offset(0, 6),
          ),
        ],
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
              transaction["icon"],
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
                  transaction["title"],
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
                      transaction["category"],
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
                        color: transaction["status"] == "Successful"
                            ? Colors.green.withOpacity(0.12)
                            : Colors.orange.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        transaction["status"],
                        style: TextStyle(
                          color: transaction["status"] == "Successful"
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
            transaction["amount"],
            style: TextStyle(
              color: isCredit ? Colors.greenAccent : Colors.redAccent,
              fontSize: getProportionateScreenWidth(14),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}