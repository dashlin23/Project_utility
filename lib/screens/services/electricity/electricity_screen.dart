import 'package:flutter/material.dart';
import '../../../core/constant/constants.dart';
import '../../../size_config.dart';
import '../../../widgets/widget_helper.dart';
import '../component/widgets/continue_button.dart';
import '../component/widgets/meter_type_selector.dart';
import '../component/widgets/transaction_header.dart';
import 'electricity_preview_screen.dart';

class ElectricityScreen extends StatefulWidget {
  const ElectricityScreen({super.key});

  static String routeName = "/electricity";

  @override
  State<ElectricityScreen> createState() => _ElectricityScreenState();
}

class _ElectricityScreenState extends State<ElectricityScreen> {
  String selectedDisco = "IKEDC";
  String selectedType = "Prepaid";
  final TextEditingController meterController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final List<int> quickAmounts = [1500, 2000, 5000, 7500];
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
              const TransactionHeader(title: "Electricity"),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Select Disco",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: getProportionateScreenWidth(18),
                ),
                decoration: BoxDecoration(
                  color: kCardColor,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: kCardBorderColor),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedDisco,
                    dropdownColor: kCardColor,
                    icon: const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Colors.white,
                    ),
                    style: const TextStyle(color: Colors.white),
                    isExpanded: true,
                    items: ["IKEDC", "EKEDC", "AEDC", "PHED", "KEDCO", "IBEDC"]
                        .map((disco) {
                          return DropdownMenuItem(
                            value: disco,
                            child: Text(
                              disco,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: getProportionateScreenWidth(14),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          );
                        })
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedDisco = value!;
                      });
                    },
                  ),
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Meter Number",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(14)),
              WidgetHelper().buildTextField(
                placeHolder: "Enter meter number",
                controller: meterController,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: getProportionateScreenHeight(30)),
              Text(
                "Meter Type",
                style: TextStyle(
                  color: kTextColor,
                  fontSize: getProportionateScreenWidth(16),
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: getProportionateScreenHeight(16)),
              MeterTypeSelector(
                selectedType: selectedType,
                onSelected: (type) {
                  setState(() {
                    selectedType = type;
                  });
                },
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
                placeHolder: "₦ Enter amount",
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
                      builder: (_) => ElectricityPreviewScreen(
                        disco: selectedDisco,
                        meterNumber: meterController.text,
                        meterType: selectedType,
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
