import 'package:flutter/material.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';

enum TextStyleType {
  TITLE,
  SUBTITLE,
  SMAL,
  CUSTOM,
}

class CustomText extends StatelessWidget {
  final String text;
  final TextStyleType? styleType;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final double? fontSize;
  CustomText(
      {super.key,
      required this.text,
      this.styleType,
      this.fontWeight,
      this.color,
      this.textAlign,
      this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(
      textAlign: textAlign,
      text,
      style: getStyle(),
    );
  }

  TextStyle getStyle() {
    TextStyle result = TextStyle();
    switch (styleType) {
      case TextStyleType.TITLE:
        result = TextStyle(
          color: color ?? AppColors.blackcolor,
          fontWeight: fontWeight ?? FontWeight.bold,
          fontSize: fontSize ?? screenWidth(19),
        );
        break;
      case TextStyleType.SUBTITLE:
        result = TextStyle(
          color: color ?? AppColors.blackcolor,
          fontWeight: fontWeight ?? FontWeight.w500,
          fontSize: screenWidth(22),
        );
        break;
      case TextStyleType.SMAL:
        result = TextStyle(
          color: color ?? AppColors.blackcolor,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontSize: fontSize ?? screenWidth(26),
        );
        break;
      case TextStyleType.CUSTOM:
        result = TextStyle(
          color: color ?? AppColors.blackcolor,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontSize: fontSize ?? screenWidth(30),
        );
        break;
      default:
        result = TextStyle(
          color: color ?? AppColors.blackcolor,
          fontWeight: fontWeight ?? FontWeight.normal,
          fontSize: fontSize ?? screenWidth(30),
        );
    }
    return result;
  }
}
