import 'package:flutter/material.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';

class DataPlanSelector extends StatelessWidget {
  const DataPlanSelector({
    super.key,
    required this.selectedPlan,
    required this.onSelected,
  });

  final Map<String, dynamic>? selectedPlan;
  final Function(Map<String, dynamic>) onSelected;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> plans = [
      {"plan": "500MB", "price": "₦150"},
      {"plan": "1GB", "price": "₦300"},
      {"plan": "2GB", "price": "₦600"},
      {"plan": "5GB", "price": "₦1500"},
      {"plan": "10GB", "price": "₦3000"},
      {"plan": "20GB", "price": "₦6000"},
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: plans.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: getProportionateScreenWidth(14),
        mainAxisSpacing: getProportionateScreenHeight(14),
        childAspectRatio: 1.4,
      ),
      itemBuilder: (context, index) {
        final plan = plans[index];
        final bool isSelected = selectedPlan == plan;
        return GestureDetector(
          onTap: () {
            onSelected(plan);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: EdgeInsets.all(getProportionateScreenWidth(16)),
            decoration: BoxDecoration(
              color: kCardColor,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: isSelected ? kPrimaryColor : kCardBorderColor,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: kPrimaryColor.withOpacity(0.25),
                        blurRadius: 16,
                      ),
                    ]
                  : [],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: getProportionateScreenWidth(10),
                    vertical: getProportionateScreenHeight(4),
                  ),
                  decoration: BoxDecoration(
                    color: kPrimaryColor.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    "SME",
                    style: TextStyle(
                      color: kPrimaryColor,
                      fontSize: getProportionateScreenWidth(10),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      plan["plan"],
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: getProportionateScreenWidth(18),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: getProportionateScreenHeight(4)),
                    Text(
                      plan["price"],
                      style: TextStyle(
                        color: kPrimaryColor,
                        fontSize: getProportionateScreenWidth(14),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
