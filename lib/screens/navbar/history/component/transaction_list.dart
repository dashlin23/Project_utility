import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';
import 'transaction_card.dart';

class TransactionList extends StatefulWidget {
  const TransactionList({super.key});

  @override
  State<TransactionList> createState() => _TransactionListState();
}

class _TransactionListState extends State<TransactionList> {
  int selectedIndex = 0;
  final List<Map<String, dynamic>> transactions = [
    {
      "title": "MTN Data Purchase",
      "category": "Data",
      "amount": "-₦1,500",
      "date": DateTime(2026, 5, 21, 10, 30),
      "icon": Icons.wifi_rounded,
      "status": "Successful",
    },
    {
      "title": "Airtime Top-up",
      "category": "Airtime",
      "amount": "-₦500",
      "date": DateTime(2026, 5, 21, 9, 15),
      "icon": Icons.phone_android_rounded,
      "status": "Successful",
    },
    {
      "title": "DSTV Subscription",
      "category": "Cable TV",
      "amount": "-₦7,500",
      "date": DateTime(2026, 5, 20, 18, 40),
      "icon": Icons.tv_rounded,
      "status": "Successful",
    },
    {
      "title": "Electricity Bill",
      "category": "Electricity",
      "amount": "-₦3,000",
      "date": DateTime(2026, 5, 19, 14, 20),
      "icon": Icons.flash_on_rounded,
      "status": "Pending",
    },
    {
      "title": "Wallet Funded",
      "category": "Wallet",
      "amount": "+₦10,000",
      "date": DateTime(2026, 5, 18, 11, 0),
      "icon": Icons.account_balance_wallet_rounded,
      "status": "Successful",
    },
  ];

  List<Map<String, dynamic>> get filteredTransactions {
    if (selectedIndex == 1) {
      return transactions.where((t) => t["category"] == "Data").toList();
    } else if (selectedIndex == 2) {
      return transactions.where((t) => t["category"] == "Airtime").toList();
    } else if (selectedIndex == 3) {
      return transactions.where((t) => t["category"] == "Cable TV").toList();
    } else if (selectedIndex == 4) {
      return transactions.where((t) => t["category"] == "Electricity").toList();
    } else if (selectedIndex == 5) {
      return transactions.where((t) => t["category"] == "Wallet").toList();
    }

    return transactions;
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
    final groupedTransactions = _groupByMonth(filteredTransactions);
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
                filterChip("Data", 1, dotColor: Colors.purpleAccent),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("Airtime", 2, dotColor: Colors.greenAccent),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("Cable", 3, dotColor: Colors.blueAccent),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("Electricity", 4, dotColor: Colors.orangeAccent),
                SizedBox(width: getProportionateScreenWidth(10)),
                filterChip("Wallet", 5, dotColor: Colors.tealAccent),
              ],
            ),
          ),
        ),
        SizedBox(height: getProportionateScreenHeight(18)),
        ...groupedTransactions.entries.map((entry) {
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
                    (transaction) => Padding(
                  padding: EdgeInsets.only(
                    bottom: getProportionateScreenHeight(14),
                  ),
                  child: TransactionCard(transaction: transaction),
                ),
              ),
            ],
          );
        }),
      ],
    );
  }

  Map<String, List<Map<String, dynamic>>> _groupByMonth(
      List<Map<String, dynamic>> transactions,
      ) {
    final Map<String, List<Map<String, dynamic>>> grouped = {};

    for (var transaction in transactions) {
      final DateTime date = transaction["date"];
      final String monthYear = DateFormat("MMMM yyyy").format(date);

      if (!grouped.containsKey(monthYear)) {
        grouped[monthYear] = [];
      }

      grouped[monthYear]!.add(transaction);
    }

    return grouped;
  }
}