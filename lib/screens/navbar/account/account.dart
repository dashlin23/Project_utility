import 'package:flutter/material.dart';
import '../../../components/custom_bottom_nav_bar.dart';
import '../../../core/constant/constants.dart';
import '../../../enums.dart';
import '../../../size_config.dart';
import '../../referral/referral_screen.dart';
import '../../settings/Settings_screen.dart';

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  static String routeName = "/account";

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  bool isDarkMode = true;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      bottomNavigationBar: const CustomBottomNavBar(
        selectedMenu: MenuState.account,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getProportionateScreenHeight(26)),
              Center(
                child: Text(
                  "Profile",
                  style: TextStyle(
                    color: kTextColor,
                    fontSize: getProportionateScreenWidth(28),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Row(
                children: [
                  Container(
                    height: getProportionateScreenWidth(78),
                    width: getProportionateScreenWidth(78),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: kPrimaryGradient,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.15),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      color: Colors.white,
                      size: 42,
                    ),
                  ),
                  SizedBox(width: getProportionateScreenWidth(18)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hi, Mark",
                          style: TextStyle(
                            color: kTextColor,
                            fontSize: getProportionateScreenWidth(20),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: getProportionateScreenHeight(6)),
                        Text(
                          "markinsdgenius@gmail.com",
                          style: TextStyle(
                            color: kSubTextColor,
                            fontSize: getProportionateScreenWidth(14),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: getProportionateScreenHeight(34)),
              Text(
                "General Settings",
                style: TextStyle(
                  color: kSubTextColor,
                  fontSize: getProportionateScreenWidth(18),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(18)),
              _accountTile(
                icon: Icons.settings_rounded,
                title: "Settings",
                subtitle: "Account, security & preferences",
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SettingsScreen.routeName,
                  );
                },
              ),
              SizedBox(height: getProportionateScreenHeight(18)),
              _accountTile(
                icon: Icons.people_alt_rounded,
                title: "My Referral",
                subtitle: "Referral earnings & commissions",
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    ReferralScreen.routeName,
                  );
                },
              ),
              SizedBox(height: getProportionateScreenHeight(18)),
              _accountTile(
                icon: Icons.logout_rounded,
                title: "Logout",
                subtitle: "Sign out from your account",
                iconColor: Colors.redAccent,
                onTap: () {},
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
            ],
          ),
        ),
      ),
    );
  }


  Widget _accountTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color iconColor = kPrimaryColor,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: EdgeInsets.all(getProportionateScreenWidth(18)),
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: kCardBorderColor),
        ),
        child: Row(
          children: [
            Container(
              height: getProportionateScreenWidth(50),
              width: getProportionateScreenWidth(50),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: iconColor,
              ),
            ),
            SizedBox(width: getProportionateScreenWidth(16)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: title == "Logout" ? Colors.redAccent : kTextColor,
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

            if (title != "Logout")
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