import 'package:flutter/material.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/custom_widget/text_custom.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';

class CustomButton extends StatelessWidget {
  final Function() ontap;
  final Size? fixedSize;
  final String text;
  final Color? backgroundColor;
  final Color? textcolor;
  const CustomButton(
      {super.key,
      required this.ontap,
      required this.text,
      this.fixedSize,
      this.backgroundColor,
      this.textcolor});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: () {
          ontap();
        },
        style: ElevatedButton.styleFrom(
          fixedSize: fixedSize,
          backgroundColor: backgroundColor ?? AppColors.maincolor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: CustomText(
          text: text,
          color: AppColors.withcolor,
          styleType: TextStyleType.TITLE,
        ));
  }
}
