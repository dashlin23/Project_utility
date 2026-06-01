import 'package:flutter/material.dart';
import '../../../core/constant/constants.dart';
import '../../../size_config.dart';
import '../component/widgets/transaction_header.dart';
import 'airtime_success_screen.dart';

class AirtimePinScreen extends StatefulWidget {
  const AirtimePinScreen({super.key, required this.amount});

  final String amount;

  @override
  State<AirtimePinScreen> createState() => _AirtimePinScreenState();
}

class _AirtimePinScreenState extends State<AirtimePinScreen> {
  String pin = "";

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(getProportionateScreenWidth(20)),
          child: Column(
            children: [
              const TransactionHeader(title: "Transaction PIN"),
              SizedBox(height: getProportionateScreenHeight(60)),
              Text(
                "Enter Transaction PIN",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(20),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(40)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(4, (index) {
                  bool filled = index < pin.length;
                  return Container(
                    margin: EdgeInsets.symmetric(
                      horizontal: getProportionateScreenWidth(8),
                    ),
                    height: getProportionateScreenWidth(18),
                    width: getProportionateScreenWidth(18),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: filled ? kPrimaryColor : kCardBorderColor,
                    ),
                  );
                }),
              ),
              const Spacer(),
              Wrap(
                spacing: getProportionateScreenWidth(18),
                runSpacing: getProportionateScreenHeight(18),
                children: List.generate(9, (index) {
                  int number = index + 1;

                  return _pinButton(number.toString());
                }),
              ),
              SizedBox(height: getProportionateScreenHeight(18)),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: getProportionateScreenWidth(82)),
                  _pinButton("0"),
                  SizedBox(width: getProportionateScreenWidth(18)),
                  GestureDetector(
                    onTap: () {
                      if (pin.isNotEmpty) {
                        setState(() {
                          pin = pin.substring(0, pin.length - 1);
                        });
                      }
                    },
                    child: Container(
                      height: getProportionateScreenWidth(82),
                      width: getProportionateScreenWidth(82),
                      decoration: BoxDecoration(
                        color: kCardColor,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: kCardBorderColor),
                      ),
                      child: const Icon(
                        Icons.backspace_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pinButton(String value) {
    return GestureDetector(
      onTap: () {
        if (pin.length >= 4) return;
        setState(() {
          pin += value;
        });
        if (pin.length == 4) {
          Future.delayed(const Duration(milliseconds: 300), () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => AirtimeSuccessScreen(amount: widget.amount),
              ),
            );
          });
        }
      },
      child: Container(
        height: getProportionateScreenWidth(82),
        width: getProportionateScreenWidth(82),
        decoration: BoxDecoration(
          color: kCardColor,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: kCardBorderColor),
        ),
        child: Center(
          child: Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: getProportionateScreenWidth(28),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
