import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../enums.dart';
import '../core/constant/constants.dart';
import '../screens/navbar/account/account.dart';
import '../screens/navbar/dashboard/home_screen.dart';
import '../screens/navbar/history/history_screen.dart';
import '../screens/navbar/wallet/wallet_screen.dart';
import '../size_config.dart';

class CustomBottomNavBar extends StatefulWidget {
  const CustomBottomNavBar({super.key, required this.selectedMenu});

  final MenuState selectedMenu;

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(getProportionateScreenHeight(12)),
      padding: EdgeInsets.symmetric(
        horizontal: getProportionateScreenWidth(10),
        vertical: getProportionateScreenHeight(10),
      ),
      decoration: BoxDecoration(
        color: kCardColor,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: kCardBorderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          buildNavBarItem(
            iconPath: "assets/svg/home.svg",
            label: 'Home',
            isSelected: MenuState.dashboard == widget.selectedMenu,
            onTap: () {
              Navigator.pushReplacementNamed(
                context,
                DashboardScreen.routeName,
              );
            },
          ),
          buildNavBarItem(
            iconPath: "assets/svg/transaction.svg",
            label: 'History',
            isSelected: MenuState.transaction == widget.selectedMenu,
            onTap: () {
              Navigator.pushReplacementNamed(context, HistoryScreen.routeName);
            },
          ),
          buildNavBarItem(
            iconPath: "assets/svg/wallet.svg",
            label: 'Wallet',
            isSelected: MenuState.wallet == widget.selectedMenu,
            onTap: () {
              Navigator.pushReplacementNamed(
                context,
                WalletHistoryScreen.routeName,
              );
            },
          ),
          buildNavBarItem(
            iconPath: "assets/svg/profile.svg",
            label: 'Account',
            isSelected: MenuState.account == widget.selectedMenu,
            onTap: () {
              Navigator.pushReplacementNamed(
                context,
                AccountScreen.routeName,
              );
            },
          ),
        ],
      ),
    );
  }

  Widget buildNavBarItem({
    required String iconPath,
    required String label,
    required bool isSelected,
    required void Function() onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: kAnimationDuration,
            padding: EdgeInsets.all(getProportionateScreenWidth(10)),
            decoration: BoxDecoration(
              gradient: isSelected ? kPrimaryGradient : null,
              color: isSelected ? null : const Color(0xFF24263A),
              shape: BoxShape.circle,
            ),
            child: AnimatedScale(
              duration: kAnimationDuration,
              scale: isSelected ? 1.12 : 1.0,
              child: SvgPicture.asset(
                iconPath,
                height: getProportionateScreenWidth(20),
                width: getProportionateScreenWidth(20),
                colorFilter: ColorFilter.mode(
                  isSelected ? Colors.white : kSubTextColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          SizedBox(height: getProportionateScreenHeight(6)),
          AnimatedDefaultTextStyle(
            duration: kAnimationDuration,
            style: TextStyle(
              color: isSelected ? kPrimaryColor : kSubTextColor,
              fontSize: getProportionateScreenWidth(10),
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
            ),
            child: Text(label),
          ),
        ],
      ),
    );
  }
}
