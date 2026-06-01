import 'package:flutter/material.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';

class TransactionHeader extends StatelessWidget {
  const TransactionHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            height: getProportionateScreenWidth(44),
            width: getProportionateScreenWidth(44),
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
          title,
          style: TextStyle(
            color: kTextColor,
            fontSize: getProportionateScreenWidth(24),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
