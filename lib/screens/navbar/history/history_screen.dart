import 'package:flutter/material.dart';
import '../../../components/custom_bottom_nav_bar.dart';
import '../../../enums.dart';
import 'component/body.dart';


class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  static String routeName = "/history";

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Body(),
      bottomNavigationBar: CustomBottomNavBar(
        selectedMenu: MenuState.transaction,
      ),
    );
  }
}