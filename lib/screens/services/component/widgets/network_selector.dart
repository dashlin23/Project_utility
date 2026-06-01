import 'package:flutter/material.dart';
import '../../../../size_config.dart';

class NetworkSelector extends StatelessWidget {
  const NetworkSelector({
    super.key,
    required this.selectedNetwork,
    required this.onSelected,
  });

  final String selectedNetwork;
  final Function(String) onSelected;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> networks = [
      {
        "name": "MTN",
        "image": "assets/images/mtn.jpg",
        "color": const Color(0xFFFFCC00),
      },
      {
        "name": "Glo",
        "image": "assets/images/glo.jpg",
        "color": const Color(0xFF00C853),
      },
      {
        "name": "9mobile",
        "image": "assets/images/airtel.png",
        "color": const Color(0xFF000000),
      },
      {
        "name": "Airtel",
        "image": "assets/images/9mobile.png",
        "color": const Color(0xFFFF1744),
      },
    ];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: networks.map((network) {
        final bool isSelected = selectedNetwork == network["name"];
        return GestureDetector(
          onTap: () {
            onSelected(network["name"]);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            height: getProportionateScreenWidth(74),
            width: getProportionateScreenWidth(74),
            padding: EdgeInsets.all(getProportionateScreenWidth(10)),
            decoration: BoxDecoration(
              color: network["color"],
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: isSelected ? Colors.white : Colors.transparent,
                width: 2,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: network["color"].withOpacity(0.45),
                        blurRadius: 15,
                        spreadRadius: 1,
                      ),
                    ]
                  : [],
            ),
            child: Image.asset(network["image"], fit: BoxFit.contain),
          ),
        );
      }).toList(),
    );
  }
}
