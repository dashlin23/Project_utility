import 'package:flutter/material.dart';
import '../../../components/custom_bottom_nav_bar.dart';
import '../../../enums.dart';
import '../../notification/components/body.dart';

class WalletHistoryScreen extends StatelessWidget {
  const WalletHistoryScreen({super.key});

  static String routeName = "/wallet-history";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Body(),
      bottomNavigationBar: CustomBottomNavBar(
        selectedMenu: MenuState.wallet,
      ),
    );
  }
}