import 'package:flutter/material.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';
import 'components/change_password_screen.dart';
import 'components/transaction_pin_screen.dart';

class SecurityScreen extends StatelessWidget {
  const SecurityScreen({super.key});

  static String routeName = "/security";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            children: [
              _header(context, "Security"),
              SizedBox(height: getProportionateScreenHeight(30)),
              _securityTile(
                Icons.lock_rounded,
                "Change Password",
                "Update your login password",
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    ChangePasswordScreen.routeName,
                  );
                },
              ),
              _securityTile(
                Icons.pin_rounded,
                "Transaction PIN",
                "Manage your payment PIN",
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    TransactionPinScreen.routeName,
                  );
                },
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
            child: const Icon(Icons.arrow_back_ios_new_rounded, color: kTextColor, size: 18),
          ),
        ),
        SizedBox(width: getProportionateScreenWidth(16)),
        Text(title, style: TextStyle(color: kTextColor, fontSize: getProportionateScreenWidth(26), fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _securityTile(
      IconData icon,
      String title,
      String subtitle, {
        required VoidCallback onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(
          bottom: getProportionateScreenHeight(16),
        ),
        padding: EdgeInsets.all(
          getProportionateScreenWidth(18),
        ),
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: kCardBorderColor),
        ),
        child: Row(
          children: [
            Icon(icon, color: kPrimaryColor),

            SizedBox(
              width: getProportionateScreenWidth(16),
            ),

            Expanded(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: kTextColor,
                      fontSize:
                      getProportionateScreenWidth(16),
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    subtitle,
                    style: TextStyle(
                      color: kSubTextColor,
                      fontSize:
                      getProportionateScreenWidth(13),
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
  }}