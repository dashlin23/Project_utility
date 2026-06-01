import 'package:flutter/material.dart';
import '../../../../../core/constant/constants.dart';
import '../../../../../size_config.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  static String routeName = "/change-password";

  @override
  State<ChangePasswordScreen> createState() =>
      _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  bool showCurrentPassword = false;
  bool showNewPassword = false;
  bool showConfirmPassword = false;

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),
              SizedBox(height: getProportionateScreenHeight(34)),
              Text(
                "Update Password",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(24),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(8)),
              Text(
                "Enter your current password and choose a new secure password.",
                style: TextStyle(
                  color: kSubTextColor,
                  fontSize: getProportionateScreenWidth(14),
                  height: 1.5,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              _passwordField(
                label: "Current Password",
                visible: showCurrentPassword,
                onToggle: () {
                  setState(() {
                    showCurrentPassword = !showCurrentPassword;
                  });
                },
              ),
              SizedBox(height: getProportionateScreenHeight(18)),
              _passwordField(
                label: "New Password",
                visible: showNewPassword,
                onToggle: () {
                  setState(() {
                    showNewPassword = !showNewPassword;
                  });
                },
              ),
              SizedBox(height: getProportionateScreenHeight(18)),
              _passwordField(
                label: "Confirm Password",
                visible: showConfirmPassword,
                onToggle: () {
                  setState(() {
                    showConfirmPassword = !showConfirmPassword;
                  });
                },
              ),
              SizedBox(height: getProportionateScreenHeight(34)),
              SizedBox(
                width: double.infinity,
                height: getProportionateScreenHeight(56),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Password update UI ready"),
                      ),
                    );
                  },
                  child: Text(
                    "Update Password",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: getProportionateScreenWidth(15),
                      fontWeight: FontWeight.bold,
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

  Widget _header(BuildContext context) {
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
            child: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: kTextColor,
              size: 18,
            ),
          ),
        ),
        SizedBox(width: getProportionateScreenWidth(16)),
        Text(
          "Change Password",
          style: TextStyle(
            color: kTextColor,
            fontSize: getProportionateScreenWidth(24),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _passwordField({
    required String label,
    required bool visible,
    required VoidCallback onToggle,
  }) {
    return TextFormField(
      obscureText: !visible,
      style: const TextStyle(color: kTextColor),
      cursorColor: kPrimaryColor,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: kSubTextColor),
        filled: true,
        fillColor: kCardColor,
        suffixIcon: IconButton(
          onPressed: onToggle,
          icon: Icon(
            visible
                ? Icons.visibility_off_rounded
                : Icons.visibility_rounded,
            color: kSubTextColor,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: kCardBorderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: kPrimaryColor,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}