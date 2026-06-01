import 'package:flutter/material.dart';

import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';
import 'components/privacy_detail_screen.dart';


class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  static String routeName = "/privacy";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            children: [
              _header(context, "Privacy"),

              SizedBox(height: getProportionateScreenHeight(30)),

              _privacyTile(
                context,
                Icons.policy_rounded,
                "Privacy Policy",
                "How we collect and protect your data",
                privacyPolicyContent,
              ),

              _privacyTile(
                context,
                Icons.description_rounded,
                "Terms & Conditions",
                "Rules and conditions for using the app",
                termsContent,
              ),

              _privacyTile(
                context,
                Icons.phone_android_rounded,
                "App Permissions",
                "Permissions required for app features",
                permissionsContent,
              ),

              _privacyTile(
                context,
                Icons.storage_rounded,
                "Data Usage",
                "How your data is used in the app",
                dataUsageContent,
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

        Text(
          title,
          style: TextStyle(
            color: kTextColor,
            fontSize: getProportionateScreenWidth(26),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _privacyTile(
      BuildContext context,
      IconData icon,
      String title,
      String subtitle,
      String content,
      ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PrivacyDetailScreen(
              title: title,
              content: content,
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(
          bottom: getProportionateScreenHeight(16),
        ),
        padding: EdgeInsets.all(getProportionateScreenWidth(18)),
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: kCardBorderColor),
        ),
        child: Row(
          children: [
            Icon(icon, color: kPrimaryColor),

            SizedBox(width: getProportionateScreenWidth(16)),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: kTextColor,
                      fontSize: getProportionateScreenWidth(16),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: getProportionateScreenHeight(4)),

                  Text(
                    subtitle,
                    style: TextStyle(
                      color: kSubTextColor,
                      fontSize: getProportionateScreenWidth(13),
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: kSubTextColor,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}

const String privacyPolicyContent =
    "We respect your privacy and are committed to protecting your personal information. "
    "Information such as your name, email address, phone number, transaction records, "
    "and wallet activity may be collected to provide secure utility payment services. "
    "Your data will not be sold to third parties.";

const String termsContent =
    "By using this app, you agree to use the service responsibly. "
    "Users are responsible for providing accurate transaction details before completing payments. "
    "Completed transactions may not be reversible once processed successfully.";

const String permissionsContent =
    "The app may request permissions such as internet access, notification access, "
    "and storage access where necessary. These permissions help provide transaction alerts, "
    "payment updates, and receipt-related features.";

const String dataUsageContent =
    "Your data is used to process wallet funding, bill payments, transaction history, "
    "notifications, and account security features. We only use information necessary "
    "to deliver and improve the app experience.";