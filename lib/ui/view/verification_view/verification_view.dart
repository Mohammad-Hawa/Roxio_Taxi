import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart'; // تأكد من استيراد الحزمة
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/shared_widget/custom_button.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';
import 'package:roxio_taxi/ui/view/home_view/home_view.dart';

class VerificationView extends StatefulWidget {
  const VerificationView({super.key});

  @override
  State<VerificationView> createState() => _VerificationViewState();
}

class _VerificationViewState extends State<VerificationView> {
  final TextEditingController controller = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: EdgeInsetsDirectional.only(top: screenWidth(15)),
          child: Form(
            key: formKey,
            autovalidateMode:
                AutovalidateMode.onUserInteraction, // التحقق التلقائي
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  margin: EdgeInsetsDirectional.only(bottom: screenWidth(15)),
                  width: screenWidth(1),
                  height: screenHeight(5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.maincolor,
                  ),
                  child: Icon(
                    size: screenWidth(5),
                    Icons.email_outlined,
                    color: AppColors.greencolor,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Verification',
                      style: TextStyle(fontSize: 25),
                    ),
                    SizedBox(
                      width: screenWidth(100),
                    ),
                    Text(
                      ' Code',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(top: screenWidth(12)),
                  child: Text(
                    'Please type the verification code',
                    style: TextStyle(fontSize: 20),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'sent to',
                      style: TextStyle(fontSize: 20),
                    ),
                    SizedBox(
                      width: screenWidth(100),
                    ),
                    Text(
                      'your number phone.',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsetsDirectional.only(
                      top: screenWidth(5), bottom: screenWidth(5)),
                  child: Pinput(
                    focusedPinTheme: PinTheme(
                      width: screenWidth(6),
                      height: screenHeight(12),
                      decoration: BoxDecoration(
                        border:
                            Border.all(width: 1, color: AppColors.greencolor),
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        color: AppColors.withcolor,
                      ),
                    ),
                    controller: controller,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter the code';
                      }
                      if (value.length != 4) {
                        return 'Code must be 4 digits';
                      }
                      return null; // إذا كانت القيمة صحيحة، نرجع null
                    },
                    closeKeyboardWhenCompleted: true,
                    defaultPinTheme: PinTheme(
                      width: screenWidth(6),
                      height: screenHeight(12),
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1,
                        ),
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                        color: AppColors.withcolor,
                      ),
                    ),
                    length: 4,
                  ),
                ),
                CustomButton(
                    fixedSize: Size(screenWidth(1.5), screenHeight(15)),
                    ontap: () {
                      if (formKey.currentState!.validate()) {
                        // للتأكد من أن التحقق ناجح
                        Get.to(HomeView());
                      }
                    },
                    text: 'Verifi')
              ],
            ),
          ),
        ),
      ),
    );
  }
}
