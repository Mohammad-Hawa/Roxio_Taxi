import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/tte/testoo.dart';
import 'package:roxio_taxi/ui/view/home_view/home_view.dart';
import 'package:roxio_taxi/ui/view/splash/splash_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: AppColors.greencolor,
          selectionColor: AppColors.greencolor,
          selectionHandleColor: AppColors.greencolor,
        ),
      ),
      debugShowCheckedModeBanner: false,
      title: 'Roxio',
      home: HomeView(),
    );
  }
}
