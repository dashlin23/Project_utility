import 'package:flutter/material.dart';
import '../../../core/constant/constants.dart';
import '../../../size_config.dart';

class NotificationCard extends StatelessWidget {
  const NotificationCard({
    super.key,
    required this.notification,
  });

  final Map<String, dynamic> notification;

  @override
  Widget build(BuildContext context) {
    final bool isRead = notification["isRead"];
    return Container(
      padding: EdgeInsets.all(getProportionateScreenWidth(14)),
      decoration: BoxDecoration(
        color: isRead ? kCardColor : kPrimaryColor.withOpacity(0.10),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isRead
              ? kCardBorderColor
              : kPrimaryColor.withOpacity(0.45),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: getProportionateScreenWidth(48),
            width: getProportionateScreenWidth(48),
            decoration: BoxDecoration(
              color: kPrimaryColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              notification["icon"],
              color: kPrimaryColor,
              size: getProportionateScreenWidth(22),
            ),
          ),
          SizedBox(width: getProportionateScreenWidth(14)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification["title"],
                        style: TextStyle(
                          color: kTextColor,
                          fontSize: getProportionateScreenWidth(15),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (!isRead)
                      Container(
                        height: getProportionateScreenWidth(8),
                        width: getProportionateScreenWidth(8),
                        decoration: const BoxDecoration(
                          color: Colors.redAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                SizedBox(height: getProportionateScreenHeight(5)),
                Text(
                  notification["message"],
                  style: TextStyle(
                    color: kSubTextColor,
                    fontSize: getProportionateScreenWidth(12),
                    height: 1.4,
                  ),
                ),
                SizedBox(height: getProportionateScreenHeight(8)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      notification["type"],
                      style: TextStyle(
                        color: kPrimaryColor,
                        fontSize: getProportionateScreenWidth(12),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      notification["time"],
                      style: TextStyle(
                        color: kSubTextColor,
                        fontSize: getProportionateScreenWidth(11),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}