import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';
import 'wallet_activity_card.dart';

class WalletActivityList extends StatefulWidget {
  const WalletActivityList({super.key});

  @override
  State<WalletActivityList> createState() => _WalletActivityListState();
}

class _WalletActivityListState extends State<WalletActivityList> {
  int selectedIndex = 0;
  final List<Map<String, dynamic>> walletActivities = [
    {
      "title": "Wallet Funded",
      "method": "Bank Transfer",
      "amount": "+₦10,000",
      "date": DateTime(2026, 5, 21, 11, 0),
      "icon": Icons.account_balance_rounded,
      "status": "Successful",
    },
    {
      "title": "Wallet Funded",
      "method": "Card Funding",
      "amount": "+₦5,000",
      "date": DateTime(2026, 5, 20, 16, 20),
      "icon": Icons.credit_card_rounded,
      "status": "Successful",
    },
    {
      "title": "Wallet Funded",
      "method": "Bank Transfer",
      "amount": "+₦20,000",
      "date": DateTime(2026, 5, 19, 8, 15),
      "icon": Icons.account_balance_rounded,
      "status": "Pending",
    },
    {
      "title": "Wallet Funded",
      "method": "USSD",
      "amount": "+₦3,500",
      "date": DateTime(2026, 5, 18, 18, 40),
      "icon": Icons.phone_android_rounded,
      "status": "Successful",
    },
  ];

  List<Map<String, dynamic>> get filteredActivities {
    if (selectedIndex == 1) {
      return walletActivities
          .where((item) => item["method"] == "Bank Transfer")
          .toList();
    } else if (selectedIndex == 2) {
      return walletActivities
          .where((item) => item["method"] == "Card Funding")
          .toList();
    } else if (selectedIndex == 3) {
      return walletActivities
          .where((item) => item["method"] == "USSD")
          .toList();
    } else if (selectedIndex == 4) {
      return walletActivities
          .where((item) => item["status"] == "Pending")
          .toList();
    }

    return walletActivities;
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
    final groupedActivities = _groupByMonth(filteredActivities);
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
                filterChip("Bank Transfer", 1, dotColor: Colors.greenAccent),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("Card", 2, dotColor: Colors.purpleAccent),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("USSD", 3, dotColor: Colors.blueAccent),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("Pending", 4, dotColor: Colors.orangeAccent),
              ],
            ),
          ),
        ),
        SizedBox(height: getProportionateScreenHeight(18)),
        ...groupedActivities.entries.map((entry) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                entry.key,
                style: TextStyle(
                  color: kSubTextColor,
                  fontSize: getProportionateScreenWidth(14),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(10)),
              ...entry.value.map(
                    (activity) => Padding(
                  padding: EdgeInsets.only(
                    bottom: getProportionateScreenHeight(14),
                  ),
                  child: WalletActivityCard(activity: activity),
                ),
              ),
            ],
          );
        }),
      ],
    );
  }

  Map<String, List<Map<String, dynamic>>> _groupByMonth(
      List<Map<String, dynamic>> activities,
      ) {
    final Map<String, List<Map<String, dynamic>>> grouped = {};

    for (var activity in activities) {
      final DateTime date = activity["date"];
      final String monthYear = DateFormat("MMMM yyyy").format(date);

      grouped.putIfAbsent(monthYear, () => []);
      grouped[monthYear]!.add(activity);
    }

    return grouped;
  }
}