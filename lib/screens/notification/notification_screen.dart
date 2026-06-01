import 'package:flutter/material.dart';
import '../../../components/custom_bottom_nav_bar.dart';
import '../../../enums.dart';
import '../navbar/history/component/body.dart';


class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static String routeName = "/notification";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Body(),
      bottomNavigationBar: CustomBottomNavBar(
        selectedMenu: MenuState.dashboard,
      ),
    );
  }
}