import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/shared_widget/custom_button.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';
import 'package:roxio_taxi/ui/view/verification_view/verification_view.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

final TextEditingController controller = TextEditingController();
GlobalKey<FormState> formKey = GlobalKey<FormState>();

class _LoginViewState extends State<LoginView> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      resizeToAvoidBottomInset: false,
      body: Form(
        key: formKey,
        child: Column(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: screenHeight(
                    3.5,
                  ),
                  width: screenWidth(1),
                  decoration: BoxDecoration(
                      color: AppColors.maincolor,
                      borderRadius:
                          BorderRadius.vertical(bottom: Radius.circular(150))),
                ),
                Positioned(
                  left: screenWidth(3),
                  top: screenWidth(15),
                  child: Image.asset(
                    width: screenWidth(3),
                    'assets/image/png/cab.png',
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(top: screenWidth(4)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Welcome to',
                    style: TextStyle(fontSize: 25),
                  ),
                  SizedBox(
                    width: screenWidth(35),
                  ),
                  Text(
                    'Roxio',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.only(
                bottom: screenWidth(15),
                top: screenWidth(5),
                end: screenWidth(15),
                start: screenWidth(15),
              ),
              child: TextFormField(
                cursorErrorColor: AppColors.maincolor,
                controller: controller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "put anything";
                  }
                },
                cursorColor: AppColors.maincolor,
                decoration: InputDecoration(
                  hintText: '+963',
                  focusedErrorBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(width: 0.5, color: AppColors.maincolor),
                      borderRadius: BorderRadius.circular(25)),
                  enabledBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(width: 0.5, color: AppColors.maincolor),
                      borderRadius: BorderRadius.circular(25)),
                  focusedBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(width: 0.5, color: AppColors.maincolor),
                      borderRadius: BorderRadius.circular(25)),
                  errorBorder: OutlineInputBorder(
                      borderSide:
                          BorderSide(width: 0.5, color: AppColors.maincolor),
                      borderRadius: BorderRadius.circular(25)),
                ),
              ),
            ),
            CustomButton(
              fixedSize: Size(screenWidth(1.5), screenHeight(15)),
              ontap: () {
                if (formKey.currentState!.validate()) {
                  Get.to(VerificationView());
                }
              },
              text: 'Get Started',
            )
          ],
        ),
      ),
    ));
  }
}
