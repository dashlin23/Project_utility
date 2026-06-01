import 'package:flutter/material.dart';

import '../../../core/constant/constants.dart';
import '../../../size_config.dart';
import 'notification_list.dart';

class Body extends StatelessWidget {
  const Body({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: getProportionateScreenWidth(20),
              vertical: getProportionateScreenHeight(14),
            ),
            color: kBackgroundColor,
            child: Row(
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
                  "Notifications",
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: getProportionateScreenWidth(26),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const Expanded(
            child: NotificationList(),
          ),
        ],
      ),
    );
  }
}