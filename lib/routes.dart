import 'package:flutter/material.dart';
import 'package:vel_ora/screens/auth/login.dart';
import 'package:vel_ora/screens/auth/register.dart';
import 'package:vel_ora/screens/fundwallet/fund_wallet_screen.dart';
import 'package:vel_ora/screens/navbar/account/account.dart';
import 'package:vel_ora/screens/navbar/dashboard/home_screen.dart';
import 'package:vel_ora/screens/navbar/history/history_screen.dart';
import 'package:vel_ora/screens/navbar/wallet/wallet_screen.dart';
import 'package:vel_ora/screens/notification/notification_screen.dart';
import 'package:vel_ora/screens/referral/referral_screen.dart';
import 'package:vel_ora/screens/services/airtime/airtime_screen.dart';
import 'package:vel_ora/screens/services/cable/cable_screen.dart';
import 'package:vel_ora/screens/services/data/data_screen.dart';
import 'package:vel_ora/screens/services/electricity/electricity_screen.dart';
import 'package:vel_ora/screens/settings/Settings_screen.dart';
import 'package:vel_ora/screens/settings/components/privacy/privacy_screen.dart';
import 'package:vel_ora/screens/settings/components/profileinformation/profile_information_screen.dart';
import 'package:vel_ora/screens/settings/components/security/components/change_password_screen.dart';
import 'package:vel_ora/screens/settings/components/security/components/transaction_pin_screen.dart';
import 'package:vel_ora/screens/settings/components/security/security_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'screens/splash/splash_screen.dart';

final Map<String, WidgetBuilder> routes = {
  SplashScreen.routeName: (context) => const SplashScreen(),
  OnboardingScreen.routeName: (context) => const OnboardingScreen(),
  DashboardScreen.routeName: (context) => const DashboardScreen(),
  LoginScreen.routeName: (context) => const LoginScreen(),
  RegisterScreen.routeName: (context) => const RegisterScreen(),
  HistoryScreen.routeName: (context) => const HistoryScreen(),
  WalletHistoryScreen.routeName: (context) => const WalletHistoryScreen(),
  AccountScreen.routeName: (context) => const AccountScreen(),
  NotificationScreen.routeName: (context) => const NotificationScreen(),
  SettingsScreen.routeName: (context) => const SettingsScreen(),
  ProfileInformationScreen.routeName: (context) => const ProfileInformationScreen(),
  SecurityScreen.routeName: (context) => const SecurityScreen(),
  PrivacyScreen.routeName: (context) => const PrivacyScreen(),
  ChangePasswordScreen.routeName: (context) => const ChangePasswordScreen(),
  TransactionPinScreen.routeName: (context) => const TransactionPinScreen(),
  ReferralScreen.routeName: (context) => const ReferralScreen(),
  FundWalletScreen.routeName: (context) => const FundWalletScreen(),
  AirtimeScreen.routeName: (context) => const AirtimeScreen(),
  DataScreen.routeName: (context) => const DataScreen(),
  CableScreen.routeName: (context) => const CableScreen(),
  ElectricityScreen.routeName: (context) => const ElectricityScreen(),
};
