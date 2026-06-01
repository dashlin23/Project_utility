import 'package:flutter/material.dart';
import '../../../../../core/constant/constants.dart';
import '../../../../../size_config.dart';

class TransactionPinScreen extends StatefulWidget {
  const TransactionPinScreen({super.key});

  static String routeName = "/transaction-pin";

  @override
  State<TransactionPinScreen> createState() => _TransactionPinScreenState();
}

class _TransactionPinScreenState extends State<TransactionPinScreen> {
  final List<TextEditingController> controllers = List.generate(
    4,
    (_) => TextEditingController(),
  );

  final List<FocusNode> focusNodes = List.generate(4, (_) => FocusNode());

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _header(context),
              SizedBox(height: getProportionateScreenHeight(40)),
              Text(
                "Create Transaction PIN",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(26),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(10)),
              Text(
                "Your transaction PIN will be used to authorize wallet payments and secure transactions.",
                style: TextStyle(
                  color: kSubTextColor,
                  fontSize: getProportionateScreenWidth(14),
                  height: 1.5,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(40)),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (index) => _pinBox(index)),
              ),
              SizedBox(height: getProportionateScreenHeight(40)),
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
                    _showSuccessDialog(context);
                  },
                  child: Text(
                    "Save PIN",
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
          "Transaction PIN",
          style: TextStyle(
            color: kTextColor,
            fontSize: getProportionateScreenWidth(24),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _pinBox(int index) {
    return SizedBox(
      width: getProportionateScreenWidth(70),
      child: TextField(
        controller: controllers[index],
        focusNode: focusNodes[index],
        obscureText: true,
        keyboardType: TextInputType.number,
        textAlign: TextAlign.center,
        maxLength: 1,
        style: TextStyle(
          color: kTextColor,
          fontSize: getProportionateScreenWidth(24),
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          counterText: "",
          filled: true,
          fillColor: kCardColor,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: kCardBorderColor),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: const BorderSide(color: kPrimaryColor, width: 1.5),
          ),
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 3) {
            FocusScope.of(context).requestFocus(focusNodes[index + 1]);
          }
        },
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          backgroundColor: kCardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: getProportionateScreenWidth(80),
                width: getProportionateScreenWidth(80),
                decoration: BoxDecoration(
                  color: kPrimaryColor.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: kPrimaryColor,
                  size: 42,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(20)),
              Text(
                "PIN Created",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(22),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(10)),
              Text(
                "Your transaction PIN has been successfully created.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: kSubTextColor,
                  fontSize: getProportionateScreenWidth(14),
                  height: 1.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
