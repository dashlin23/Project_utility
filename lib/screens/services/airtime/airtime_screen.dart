import 'package:flutter/material.dart';
import '../../../core/constant/constants.dart';
import '../../../size_config.dart';
import '../../../widgets/widget_helper.dart';
import '../component/widgets/continue_button.dart';
import '../component/widgets/network_selector.dart';
import '../component/widgets/transaction_header.dart';
import 'airtime_preview_screen.dart';

class AirtimeScreen extends StatefulWidget {
  const AirtimeScreen({super.key});

  static String routeName = "/airtime";

  @override
  State<AirtimeScreen> createState() => _AirtimeScreenState();
}

class _AirtimeScreenState extends State<AirtimeScreen> {

  String selectedNetwork = "MTN";
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final List<int> quickAmounts = [100, 200, 500, 1000];
  int selectedAmount = 0;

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
              const TransactionHeader(title: "Airtime"),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Select Network",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              NetworkSelector(
                selectedNetwork: selectedNetwork,
                onSelected: (network) {
                  setState(() {
                    selectedNetwork = network;
                  });
                },
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Phone Number",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(14)),
              WidgetHelper().buildTextField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                placeHolder:"+234",
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Amount",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(14)),
              WidgetHelper().buildTextField(
                placeHolder:"₦ Enter amount",
                controller: amountController,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: getProportionateScreenHeight(22)),
              Wrap(
                spacing: getProportionateScreenWidth(12),
                runSpacing: getProportionateScreenHeight(12),
                children: quickAmounts.map((amount) {
                  final bool isSelected = selectedAmount == amount;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedAmount = amount;
                        amountController.text = amount.toString();
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      padding: EdgeInsets.symmetric(
                        horizontal: getProportionateScreenWidth(20),
                        vertical: getProportionateScreenHeight(12),
                      ),
                      decoration: BoxDecoration(
                        gradient: isSelected ? kPrimaryGradient : null,
                        color: isSelected ? null : kCardColor,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isSelected
                              ? Colors.transparent
                              : kCardBorderColor,
                        ),
                      ),
                      child: Text(
                        "₦$amount",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: getProportionateScreenWidth(13),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              SizedBox(height: getProportionateScreenHeight(50)),
              ContinueButton(
                text: "Continue",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AirtimePreviewScreen(
                        network: selectedNetwork,
                        phone: phoneController.text,
                        amount: amountController.text,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
