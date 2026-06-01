import 'package:flutter/material.dart';
import '../../../core/constant/constants.dart';
import '../../../size_config.dart';
import '../../../widgets/widget_helper.dart';
import '../component/widgets/cable_plan_selector.dart';
import '../component/widgets/cable_selector.dart';
import '../component/widgets/continue_button.dart';
import '../component/widgets/transaction_header.dart';
import 'cable_preview_screen.dart';

class CableScreen extends StatefulWidget {
  const CableScreen({super.key});

  static String routeName = "/cable";

  @override
  State<CableScreen> createState() => _CableScreenState();
}

class _CableScreenState extends State<CableScreen> {

  String selectedCable = "DSTV";
  final TextEditingController smartCardController = TextEditingController();
  Map<String, dynamic>? selectedPlan;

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
              const TransactionHeader(title: "Cable TV"),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Select Provider",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              CableSelector(
                selectedCable: selectedCable,
                onSelected: (provider) {
                  setState(() {
                    selectedCable = provider;
                  });
                },
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Smartcard Number",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(14)),
              WidgetHelper().buildTextField(
                placeHolder:"Enter smartcard number",
                controller: smartCardController,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Select Package",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              CablePlanSelector(
                selectedPlan: selectedPlan,
                onSelected: (plan) {
                  setState(() {
                    selectedPlan = plan;
                  });
                },
              ),
              SizedBox(height: getProportionateScreenHeight(40)),
              ContinueButton(
                text: "Continue",
                onPressed: () {
                  if (selectedPlan == null) {
                    return;
                  }
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CablePreviewScreen(
                        provider: selectedCable,
                        smartcard: smartCardController.text,
                        plan: selectedPlan!["plan"],
                        amount: selectedPlan!["price"],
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
