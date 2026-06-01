import 'package:flutter/material.dart';
import '../../../components/custom_bottom_nav_bar.dart';
import '../../../core/constant/constants.dart';
import '../../../enums.dart';
import '../../../size_config.dart';
import '../../fundwallet/fund_wallet_screen.dart';
import '../../notification/notification_screen.dart';
import '../../referral/referral_screen.dart';
import '../../services/airtime/airtime_screen.dart';
import '../../services/cable/cable_screen.dart';
import '../../services/data/data_screen.dart';
import '../../services/electricity/electricity_screen.dart';
import 'components/item.dart';
import 'components/recent_transaction_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  static String routeName = "/dashboard";

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isBalanceVisible = false;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      bottomNavigationBar: const CustomBottomNavBar(
        selectedMenu: MenuState.dashboard,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: getProportionateScreenHeight(20)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: getProportionateScreenWidth(54),
                        width: getProportionateScreenWidth(54),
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
                          size: 30,
                        ),
                      ),
                      SizedBox(width: getProportionateScreenWidth(12)),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hello, Mark",
                            style: TextStyle(
                              color: kTextColor,
                              fontSize: getProportionateScreenWidth(20),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: getProportionateScreenHeight(4)),
                          Text(
                            "Experience swift bill payment",
                            style: TextStyle(
                              color: kSubTextColor,
                              fontSize: getProportionateScreenWidth(12),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        NotificationScreen.routeName,
                      );
                    },
                    child: Container(
                      height: getProportionateScreenWidth(46),
                      width: getProportionateScreenWidth(46),
                      decoration: BoxDecoration(
                        color: kCardColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: kCardBorderColor),
                      ),
                      child: const Icon(
                        Icons.notifications_none_rounded,
                        color: kTextColor,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: getProportionateScreenHeight(26)),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(getProportionateScreenWidth(22)),
                decoration: BoxDecoration(
                  gradient: kPrimaryGradient,
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Wallet Balance",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: getProportionateScreenWidth(14),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              isBalanceVisible = !isBalanceVisible;
                            });
                          },
                          child: Icon(
                            isBalanceVisible
                                ? Icons.visibility_off_rounded
                                : Icons.visibility_rounded,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: getProportionateScreenHeight(10)),
                    Text(
                      isBalanceVisible ? "₦0.00" : "**********",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: getProportionateScreenWidth(32),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                    SizedBox(height: getProportionateScreenHeight(22)),
                    Row(
                      children: [
                        _walletAction(Icons.add, "Fund Wallet", () {
                          Navigator.pushNamed(
                            context,
                            FundWalletScreen.routeName,
                          );
                        }),
                        SizedBox(width: getProportionateScreenWidth(12)),
                        _walletAction(
                          Icons.people_alt_outlined,
                          "Referral",
                          () {
                            Navigator.pushNamed(
                              context,
                              ReferralScreen.routeName,
                            );
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(28)),
              Text(
                "Services",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(20),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: getProportionateScreenWidth(12),
                mainAxisSpacing: getProportionateScreenHeight(16),
                children: [
                  ServiceItem(
                    icon: "assets/svg/data.svg",
                    title: "Data",
                    onTap: () {
                      Navigator.pushNamed(context, DataScreen.routeName);
                    },
                  ),
                  ServiceItem(
                    icon: "assets/svg/airtime.svg",
                    title: "Airtime",
                    onTap: () {
                      Navigator.pushNamed(context, AirtimeScreen.routeName);
                    },
                  ),
                  ServiceItem(
                    icon: "assets/svg/cable.svg",
                    title: "Cable",
                    onTap: () {
                      Navigator.pushNamed(context, CableScreen.routeName);
                    },
                  ),
                  ServiceItem(
                    icon: "assets/svg/electricity.svg",
                    title: "Bills",
                    onTap: () {
                      Navigator.pushNamed(context, ElectricityScreen.routeName);
                    },
                  ),
                ],
              ),
              SizedBox(height: getProportionateScreenHeight(32)),
              const RecentTransactionCard(),
              SizedBox(height: getProportionateScreenHeight(30),),
            ],
          ),
        ),
      ),
    );
  }

  Widget _walletAction(IconData icon, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: getProportionateScreenWidth(14),
          vertical: getProportionateScreenHeight(9),
        ),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.18),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white, size: 17),
            SizedBox(width: getProportionateScreenWidth(6)),
            Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontSize: getProportionateScreenWidth(12),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
