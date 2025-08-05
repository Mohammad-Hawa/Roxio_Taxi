import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';

void customLoader() => BotToast.showCustomLoading(toastBuilder: (context) {
      return Container(
        decoration: BoxDecoration(
            color: Color.fromARGB(255, 247, 103, 103).withOpacity(0.5),
            borderRadius: BorderRadius.circular(10)),
        width: screenWidth(4),
        height: screenWidth(4),
        child: SpinKitCircle(
          color: AppColors.greencolor,
          size: screenWidth(8),
        ),
      );
    });

double screenWidth(double percent) {
  BuildContext context = Get.context!;
  MediaQueryData mediaQuery = MediaQuery.of(context);
  bool isPortrait = mediaQuery.orientation == Orientation.portrait;

  return isPortrait
      ? mediaQuery.size.width / percent
      : mediaQuery.size.height / percent;
}

double screenHeight(double percent) {
  BuildContext context = Get.context!;
  MediaQueryData mediaQuery = MediaQuery.of(context);
  bool isPortrait = mediaQuery.orientation == Orientation.portrait;

  return isPortrait
      ? mediaQuery.size.height / percent
      : mediaQuery.size.width / percent;
}
