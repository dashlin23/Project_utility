import 'package:flutter/material.dart';
import '../../../../core/constant/constants.dart';
import '../../../../size_config.dart';

class MeterTypeSelector extends StatelessWidget {
  const MeterTypeSelector({
    super.key,
    required this.selectedType,
    required this.onSelected,
  });

  final String selectedType;
  final Function(String) onSelected;

  @override
  Widget build(BuildContext context) {
    final List<String> types = ["Prepaid", "Postpaid"];
    return Row(
      children: types.map((type) {
        final bool isSelected = selectedType == type;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              onSelected(type);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: EdgeInsets.only(
                right: type == "Prepaid" ? getProportionateScreenWidth(14) : 0,
              ),
              padding: EdgeInsets.symmetric(
                vertical: getProportionateScreenHeight(16),
              ),
              decoration: BoxDecoration(
                color: isSelected ? kPrimaryColor : kCardColor,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isSelected ? kPrimaryColor : kCardBorderColor,
                ),
              ),
              child: Center(
                child: Text(
                  type,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: getProportionateScreenWidth(14),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
