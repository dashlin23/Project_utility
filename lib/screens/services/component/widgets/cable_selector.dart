import 'package:flutter/material.dart';
import '../../../../size_config.dart';

class CableSelector extends StatelessWidget {
  const CableSelector({
    super.key,
    required this.selectedCable,
    required this.onSelected,
  });

  final String selectedCable;
  final Function(String) onSelected;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> providers = [
      {
        "name": "DSTV",
        "image": "assets/images/dstv.png",
        "color": const Color(0xFF0057B8),
      },
      {
        "name": "GOTV",
        "image": "assets/images/gotv.png",
        "color": const Color(0xFF00A651),
      },
      {
        "name": "Startimes",
        "image": "assets/images/startimes.jpg",
        "color": const Color(0xFFFFB300),
      },
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: providers.map((provider) {
        final bool isSelected = selectedCable == provider["name"];
        return GestureDetector(
          onTap: () {
            onSelected(provider["name"]);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: getProportionateScreenWidth(78),
            width: getProportionateScreenWidth(92),
            padding: EdgeInsets.all(getProportionateScreenWidth(12)),
            decoration: BoxDecoration(
              color: provider["color"],
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 2,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: provider["color"].withOpacity(0.35),
                        blurRadius: 15,
                      ),
                    ]
                  : [],
            ),
            child: Image.asset(provider["image"], fit: BoxFit.contain),
          ),
        );
      }).toList(),
    );
  }
}
