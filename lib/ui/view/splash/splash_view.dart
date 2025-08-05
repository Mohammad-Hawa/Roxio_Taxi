import 'package:flutter/material.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';
import 'package:roxio_taxi/ui/view/login_view/login_view.dart';
class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 2)).then(
      (value) {
        return Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LoginView(),
            ));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      backgroundColor: AppColors.maincolor,
      body: Center(
        child: Image.asset(
          'assets/image/png/logo.png',
          width: screenWidth(2),
        ),
      ),
    ));
  }
}
