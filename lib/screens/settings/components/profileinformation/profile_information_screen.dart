import 'package:flutter/material.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';

class ProfileInformationScreen extends StatelessWidget {
  const ProfileInformationScreen({super.key});

  static String routeName = "/profile-information";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            children: [
              _header(context, "Profile Information"),
              SizedBox(height: getProportionateScreenHeight(30)),
              _infoTile("Full Name", "Mark Debere"),
              _infoTile("Username", "markinsdgenius"),
              _infoTile("Email Address", "markinsdgenius@gmail.com"),
              _infoTile("Phone Number", "+234 000 000 0000"),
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
            child: const Icon(Icons.arrow_back_ios_new_rounded, color: kTextColor, size: 18),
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

  Widget _infoTile(String title, String value) {
    return Container(
      margin: EdgeInsets.only(bottom: getProportionateScreenHeight(16)),
      padding: EdgeInsets.all(getProportionateScreenWidth(18)),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kCardBorderColor),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(title, style: TextStyle(color: kSubTextColor, fontSize: getProportionateScreenWidth(13))),
          ),
          Text(value, style: TextStyle(color: kTextColor, fontSize: getProportionateScreenWidth(14), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}