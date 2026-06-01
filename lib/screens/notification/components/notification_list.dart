import 'package:flutter/material.dart';

import '../../../core/constant/constants.dart';
import '../../../size_config.dart';
import 'notification_card.dart';

class NotificationList extends StatefulWidget {
  const NotificationList({super.key});

  @override
  State<NotificationList> createState() => _NotificationListState();
}

class _NotificationListState extends State<NotificationList> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> notifications = [
    {
      "title": "Wallet Funded Successfully",
      "message": "Your wallet has been credited with ₦10,000.",
      "type": "Wallet",
      "time": "Today, 11:00 AM",
      "icon": Icons.account_balance_wallet_rounded,
      "isRead": false,
    },
    {
      "title": "Data Purchase Successful",
      "message": "You purchased MTN 2GB data bundle successfully.",
      "type": "Data",
      "time": "Today, 10:30 AM",
      "icon": Icons.wifi_rounded,
      "isRead": false,
    },
    {
      "title": "Airtime Top-up Completed",
      "message": "Your ₦500 airtime purchase was completed.",
      "type": "Airtime",
      "time": "Today, 9:15 AM",
      "icon": Icons.phone_android_rounded,
      "isRead": true,
    },
    {
      "title": "Electricity Payment Pending",
      "message": "Your electricity bill payment is being processed.",
      "type": "Bills",
      "time": "Yesterday, 6:20 PM",
      "icon": Icons.flash_on_rounded,
      "isRead": true,
    },
    {
      "title": "Referral Bonus Earned",
      "message": "You earned ₦250 from a successful referral.",
      "type": "Referral",
      "time": "Monday, 2:00 PM",
      "icon": Icons.people_alt_rounded,
      "isRead": false,
    },
  ];

  List<Map<String, dynamic>> get filteredNotifications {
    if (selectedIndex == 1) {
      return notifications.where((n) => n["isRead"] == false).toList();
    } else if (selectedIndex == 2) {
      return notifications.where((n) => n["type"] == "Wallet").toList();
    } else if (selectedIndex == 3) {
      return notifications.where((n) => n["type"] == "Data").toList();
    }
    return notifications;
  }

  Widget filterChip(String title, int index, {Color? dotColor}) {
    final bool isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: getProportionateScreenWidth(16),
          vertical: getProportionateScreenHeight(10),
        ),
        decoration: BoxDecoration(
          gradient: isSelected ? kPrimaryGradient : null,
          color: isSelected ? null : kCardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? Colors.transparent : kCardBorderColor,
          ),
        ),
        child: Row(
          children: [
            if (dotColor != null)
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: dotColor,
                  shape: BoxShape.circle,
                ),
              ),
            if (dotColor != null) const SizedBox(width: 6),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? Colors.white : kSubTextColor,
                fontSize: getProportionateScreenWidth(13),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(
        horizontal: getProportionateScreenWidth(20),
        vertical: getProportionateScreenHeight(10),
      ),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: kCardColor,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: kCardBorderColor),
            ),
            child: Row(
              children: [
                filterChip("All", 0),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("Unread", 1, dotColor: Colors.redAccent),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("Wallet", 2, dotColor: Colors.greenAccent),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("Data", 3, dotColor: Colors.purpleAccent),
              ],
            ),
          ),
        ),
        SizedBox(height: getProportionateScreenHeight(18)),
        ...filteredNotifications.map(
              (notification) => Padding(
            padding: EdgeInsets.only(
              bottom: getProportionateScreenHeight(14),
            ),
            child: NotificationCard(notification: notification),
          ),
        ),
      ],
    );
  }
}