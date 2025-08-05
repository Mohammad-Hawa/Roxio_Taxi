import 'package:flutter/material.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/custom_widget/text_custom.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';

class CustomCar extends StatelessWidget {
  final String imagecar;
  final String namecar;
  const CustomCar({super.key, required this.imagecar, required this.namecar});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsetsDirectional.only(
          end: screenWidth(25), start: screenWidth(25)),
      width: screenWidth(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppColors.withcolor,
        border:
            Border.all(width: screenWidth(150), color: AppColors.greencolor),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Image.asset(
            imagecar,
            height: screenHeight(40),
          ),
          CustomText(
            text: namecar,
            fontSize: screenWidth(25),
          )
        ],
      ),
    );
  }
}
