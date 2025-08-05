import 'package:flutter/material.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/custom_widget/text_custom.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';

class sdas extends StatelessWidget {
  const sdas({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Center(
          child: Container(
            margin: EdgeInsetsDirectional.only(start: screenWidth(25)),
            width: screenWidth(3),
            height: screenWidth(3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: AppColors.withcolor,
              border: Border.all(),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Image.asset(
                  'assets/image/png/Path 20.png',
                  height: screenHeight(25),
                ),
                CustomText(
                  text: 'Economy',
                  styleType: TextStyleType.SUBTITLE,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
