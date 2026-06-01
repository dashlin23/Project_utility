import 'package:flutter/material.dart';
import '../../../core/constant/constants.dart';
import '../../../size_config.dart';
import '../../../widgets/widget_helper.dart';
import '../component/widgets/continue_button.dart';
import '../component/widgets/data_plan_selector.dart';
import '../component/widgets/network_selector.dart';
import '../component/widgets/transaction_header.dart';
import 'data_preview_screen.dart';

class DataScreen extends StatefulWidget {
  const DataScreen({super.key});

  static String routeName = "/data";

  @override
  State<DataScreen> createState() => _DataScreenState();
}

class _DataScreenState extends State<DataScreen> {

  String selectedNetwork = "MTN";
  final TextEditingController phoneController = TextEditingController();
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
              const TransactionHeader(title: "Buy Data"),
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
                placeHolder: "+234",
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Select Plan",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              DataPlanSelector(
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
                      builder: (_) => DataPreviewScreen(
                        network: selectedNetwork,
                        phone: phoneController.text,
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
