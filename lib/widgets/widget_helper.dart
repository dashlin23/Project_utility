import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../core/constant/constants.dart';
import '../size_config.dart';

class WidgetHelper {
  // MODERN BUTTON WITH SVG ICON
  Widget buildModernButtonWithIcon({
    required String text,
    required Color color,
    String? svgName,
    required VoidCallback? onPressed,
  }) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: svgName != null
          ? SvgPicture.asset(
        "assets/svg/$svgName",
        colorFilter: const ColorFilter.mode(
          Colors.white,
          BlendMode.srcIn,
        ),
        height: getProportionateScreenHeight(20),
      )
          : const SizedBox.shrink(),
      label: Text(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: getProportionateScreenWidth(16),
          vertical: getProportionateScreenHeight(14),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(
            getProportionateScreenWidth(14),
          ),
        ),
        elevation: 2,
        textStyle: TextStyle(
          fontSize: getProportionateScreenWidth(15),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // FLUSHBAR MESSAGE
  static Future flushBar(
      BuildContext context,
      String title,
      String message, {
        Color backgroundColor = kPrimaryColor,
      }) {
    return Flushbar(
      margin: EdgeInsets.all(getProportionateScreenHeight(12)),
      backgroundColor: backgroundColor,
      duration: const Duration(seconds: 2),
      flushbarPosition: FlushbarPosition.BOTTOM,
      maxWidth: getProportionateScreenWidth(330),
      borderRadius: BorderRadius.circular(20),
      flushbarStyle: FlushbarStyle.FLOATING,
      titleText: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.w800,
          fontSize: getProportionateScreenWidth(17),
          color: Colors.white,
        ),
      ),
      messageText: Text(
        message,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: getProportionateScreenWidth(14),
          color: Colors.white70,
        ),
      ),
    ).show(context);
  }

  // SMALL MODERN BUTTON
  static Widget buildModernButton({
    required String text,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        right: getProportionateScreenWidth(8),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: getProportionateScreenWidth(14),
            vertical: getProportionateScreenHeight(8),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              getProportionateScreenWidth(10),
            ),
          ),
          elevation: 0,
          textStyle: TextStyle(
            fontSize: getProportionateScreenWidth(12),
            fontWeight: FontWeight.w600,
          ),
        ),
        child: Text(text),
      ),
    );
  }

  // STATUS BADGE
  Widget buildStatusBadge({
    required String text,
    required Color backgroundColor,
    required Color textColor,
    IconData? icon,
  }) {
    return Container(
      margin: EdgeInsets.only(
        top: getProportionateScreenHeight(6),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: getProportionateScreenWidth(12),
        vertical: getProportionateScreenHeight(6),
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: getProportionateScreenWidth(15),
              color: textColor,
            ),
            SizedBox(width: getProportionateScreenWidth(6)),
          ],
          Text(
            text,
            style: TextStyle(
              color: textColor,
              fontSize: getProportionateScreenWidth(12),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // MODAL BUTTON
  Widget buildStyledModalButton({
    required String text,
    required VoidCallback onPressed,
    required double fontSize,
  }) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: kPrimaryColor,
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(
          horizontal: getProportionateScreenWidth(14),
          vertical: getProportionateScreenHeight(8),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
        ),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }

  // REMOVE HTML TAGS
  String stripHtml(String? htmlString) {
    if (htmlString == null || htmlString.isEmpty) return '';
    return htmlString.replaceAll(RegExp(r'<[^>]+>'), '');
  }

  // LABEL VALUE TEXT
  RichText visitData(String title, String value) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$title: ',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: kTextColor,
            ),
          ),
          TextSpan(
            text: value,
            style: const TextStyle(
              color: kSubTextColor,
            ),
          ),
        ],
      ),
    );
  }

  // INPUT DECORATION
  InputDecoration buildInputDecoration(
      String? labelText,
      String? hintText,
      ) {
    return InputDecoration(
      labelText: labelText,
      hintText: hintText,
      filled: true,
      fillColor: kCardColor,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: kCardBorderColor,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: kPrimaryColor,
          width: 1.5,
        ),
      ),
      hintStyle: const TextStyle(
        color: kSubTextColor,
        fontStyle: FontStyle.italic,
      ),
      labelStyle: TextStyle(
        color: kSubTextColor,
        fontSize: getProportionateScreenWidth(14),
      ),
    );
  }

  // TEXT FIELD
  Widget buildTextField({
    String? label,
    String? initialValue,
    String? helpText,
    TextEditingController? controller,
    TextInputType? keyboardType,
    bool readOnly = false,
    bool enabled = true,
    Function(String)? onChanged,
    Function()? onTap,
    int? maxLines = 1,
    int minLines = 1,
    String? Function(String?)? validator,
    String? placeHolder,
  }) {
    return TextFormField(
      textCapitalization: TextCapitalization.sentences,
      inputFormatters: [
        TextInputFormatter.withFunction((oldValue, newValue) {
          if (newValue.text.isEmpty) return newValue;

          final newText =
              newValue.text[0].toUpperCase() + newValue.text.substring(1);

          return newValue.copyWith(
            text: newText,
            selection: TextSelection.collapsed(
              offset: newValue.selection.end,
            ),
          );
        }),
      ],
      initialValue: initialValue,
      controller: controller,
      keyboardType: keyboardType,
      readOnly: readOnly,
      onChanged: onChanged,
      onTap: onTap,
      minLines: minLines,
      maxLines: maxLines,
      enabled: enabled,
      decoration: buildInputDecoration(label, placeHolder),
      validator: validator,
      cursorColor: kPrimaryColor,
      style: const TextStyle(
        color: kTextColor,
      ),
    );
  }
}

class VersionWidget extends StatelessWidget {
  const VersionWidget({
    super.key,
    required this.appVersion,
  });

  final String? appVersion;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: getProportionateScreenHeight(16),
      left: 0,
      right: 0,
      child: Center(
        child: Text(
          appVersion != null ? 'Version $appVersion' : '',
          style: TextStyle(
            fontSize: getProportionateScreenWidth(12),
            color: kSubTextColor.withOpacity(0.6),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}