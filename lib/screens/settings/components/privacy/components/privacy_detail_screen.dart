import 'package:flutter/material.dart';
import '../../../../../core/constant/constants.dart';
import '../../../../../size_config.dart';

class PrivacyDetailScreen extends StatelessWidget {
  const PrivacyDetailScreen({
    super.key,
    required this.title,
    required this.content,
  });

  final String title;
  final String content;

  static String routeName = "/privacy-detail";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context, title),
              SizedBox(height: getProportionateScreenHeight(30)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(getProportionateScreenWidth(20)),
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: kCardBorderColor),
                ),
                child: Text(
                  content,
                  style: TextStyle(
                    color: kSubTextColor,
                    fontSize: getProportionateScreenWidth(14),
                    height: 1.7,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _header(BuildContext context, String title) {
    return Row(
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
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              color: kTextColor,
              fontSize: getProportionateScreenWidth(24),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}