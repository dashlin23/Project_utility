import 'package:flutter/material.dart';

import '../../core/constant/constants.dart';
import '../../size_config.dart';
import 'components/privacy/privacy_screen.dart';
import 'components/profileinformation/profile_information_screen.dart';
import 'components/security/security_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  static String routeName = "/settings";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(20),
          ),
          child: Column(
            children: [
              SizedBox(height: getProportionateScreenHeight(20)),
              Row(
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
                    "Settings",
                    style: TextStyle(
                      color: kTextColor,
                      fontSize: getProportionateScreenWidth(26),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              _settingsTile(
                context,
                icon: Icons.person_rounded,
                title: "Profile Information",
                subtitle: "View your account details",
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    ProfileInformationScreen.routeName,
                  );
                },
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              _settingsTile(
                context,
                icon: Icons.lock_rounded,
                title: "Security",
                subtitle: "Password and transaction PIN",
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    SecurityScreen.routeName,
                  );
                },
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              _settingsTile(
                context,
                icon: Icons.privacy_tip_rounded,
                title: "Privacy",
                subtitle: "Policy, terms and app permissions",
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    PrivacyScreen.routeName,
                  );
                },
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: getProportionateScreenWidth(6),
                ),
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: kCardBorderColor),
                ),
                child: ListTile(
                  onTap: () async {
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (_) => AlertDialog(
                        backgroundColor: kCardColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                        title: Text(
                          "Delete Account",
                          style: TextStyle(
                            color: kTextColor,
                            fontSize:
                            getProportionateScreenHeight(18),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        content: Text(
                          "Your account and all stored data will be permanently deleted. "
                              "This action cannot be undone.",
                          style: TextStyle(
                            color: kSubTextColor,
                            fontSize:
                            getProportionateScreenHeight(13),
                            height: 1.5,
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(context, false),
                            child: Text(
                              "Cancel",
                              style: TextStyle(
                                color: kSubTextColor,
                                fontSize:
                                getProportionateScreenHeight(13),
                              ),
                            ),
                          ),
                          FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.redAccent,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () =>
                                Navigator.pop(context, true),
                            child: Text(
                              "Delete",
                              style: TextStyle(
                                fontSize:
                                getProportionateScreenHeight(13),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "Delete account feature coming soon",
                          ),
                        ),
                      );
                    }
                  },
                  minLeadingWidth: 24,
                  leading: Container(
                    height: getProportionateScreenWidth(42),
                    width: getProportionateScreenWidth(42),
                    decoration: BoxDecoration(
                      color:
                      Colors.redAccent.withOpacity(0.12),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.delete_forever_rounded,
                      color: Colors.redAccent,
                    ),
                  ),
                  title: Text(
                    "Delete Account",
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontSize:
                      getProportionateScreenHeight(14),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Text(
                    "Permanently remove your account",
                    style: TextStyle(
                      color: kSubTextColor,
                      fontSize:
                      getProportionateScreenHeight(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _settingsTile(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required VoidCallback onTap,
        Color iconColor = kPrimaryColor,
        Color titleColor = kTextColor,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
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
                      color: titleColor,
                      fontSize:
                      getProportionateScreenWidth(16),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(
                    height:
                    getProportionateScreenHeight(4),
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
  }
}