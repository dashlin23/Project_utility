import 'package:flutter/material.dart';

// COLORS
const kPrimaryColor = Color(0xFF7B61FF);
const kSecondaryColor = Color(0xFF9F7AEA);
const kBackgroundColor = Color(0xFF0F0F1B);
const kCardColor = Color(0xFF1A1B2E);
const kTextColor = Colors.white;
const kSubTextColor = Color(0xFFB0B3C7);
const kSuccessColor = Color(0xFF22C55E);
const kErrorColor = Color(0xFFEF4444);
const kCardBorderColor = Color(0xFF2A2B3D);

// GRADIENT
const kPrimaryGradient = LinearGradient(
  colors: [Color(0xFF7B61FF), Color(0xFF9F7AEA)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

// ANIMATION
const kAnimationDuration = Duration(milliseconds: 250);

// APP
const String appName = "Velora";

// IMAGES
const String logo = 'assets/images/logo.png';

// SVG ICONS
const String airtimeSvg = 'assets/svg/airtime.svg';
const String dataSvg = 'assets/svg/data.svg';
const String cableSvg = 'assets/svg/cable.svg';
const String electricitySvg = 'assets/svg/electricity.svg';
const String walletSvg = 'assets/svg/wallet.svg';

// FORM ERRORS
const String kEmailNullError = "Please enter your email";
const String kInvalidEmailError = "Please enter a valid email";
const String kPassNullError = "Please enter your password";
const String kShortPassError = "Password is too short";
const String kMatchPassError = "Passwords don't match";

// INPUT DECORATION
InputDecoration customInputDecoration({
  required String hintText,
  IconData? prefixIcon,
}) {
  return InputDecoration(
    hintText: hintText,

    hintStyle: const TextStyle(color: kSubTextColor, fontSize: 14),

    prefixIcon: prefixIcon != null
        ? Icon(prefixIcon, color: kSubTextColor)
        : null,

    filled: true,
    fillColor: kCardColor,

    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),

    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: BorderSide.none,
    ),

    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(18),
      borderSide: const BorderSide(color: kPrimaryColor, width: 1.5),
    ),
  );
}
