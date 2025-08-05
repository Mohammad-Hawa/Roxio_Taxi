import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roxio_taxi/ui/shared/custom_widget/custom_textformfield.dart';
import 'package:roxio_taxi/ui/shared/custom_widget/text_custom.dart';
import 'package:roxio_taxi/ui/shared/shared_widget/custom_button.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';
import 'select_destination_controller.dart';
import '../../shared/colors.dart';

class SelectDestinationView extends StatelessWidget {
  final SelectDestinationController controller =
      Get.put(SelectDestinationController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.withcolor,
        appBar: AppBar(
          backgroundColor: AppColors.withcolor,
          elevation: 0,
          centerTitle: true,
          title: Text(
            'Select Destination',
            style: TextStyle(color: AppColors.maincolor),
          ),
        ),
        body: Obx(
          () => Padding(
            padding: EdgeInsets.symmetric(horizontal: screenWidth(35)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: EdgeInsets.symmetric(vertical: screenWidth(15)),
                  padding: EdgeInsets.symmetric(
                      horizontal: screenWidth(30), vertical: screenWidth(20)),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.maincolor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomFormField(
                        controller: controller.fromController,
                        hintText: 'From ',
                        icon: Icons.my_location,
                      ),
                      Padding(
                        padding:
                            EdgeInsets.symmetric(vertical: screenWidth(50)),
                        child: Icon(
                          Icons.swap_vert_rounded,
                          color: AppColors.greencolor,
                          size: screenWidth(12),
                        ),
                      ),
                      CustomFormField(
                        controller: controller.toController,
                        hintText: 'To ',
                        icon: Icons.location_on_outlined,
                        onChanged: controller.onSearchChanged,
                      ),
                    ],
                  ),
                ),
                Row(
                  // محاذاة العناصر إلى البداية
                  children: [
                    Icon(
                      Icons.directions_bus,
                      color: AppColors.greencolor,
                    ),
                    CustomText(
                      text: "Destinations",
                      styleType: TextStyleType.SUBTITLE,
                    ),
                  ],
                ),
                // ⬇️ اقتراحات سريعة من داخل الحقل
                ...controller.suggestions
                    .map(
                      (s) => Padding(
                        padding:
                            EdgeInsetsDirectional.only(top: screenWidth(20)),
                        child: GestureDetector(
                          onTap: () => controller.selectSuggestion(s),
                          child: Row(
                            children: [
                              Icon(Icons.location_on,
                                  color: AppColors.maincolor),
                              Text(
                                s,
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
                // ✅ زر تأكيد الوجهة
                Padding(
                  padding: EdgeInsetsDirectional.only(top: screenWidth(15)),
                  child: CustomButton(
                    fixedSize: Size(screenWidth(1), screenHeight(15)),
                    ontap: () {
                      // التعامل مع التأكيد
                      Get.snackbar("well done", "تم تأكيد الوجهة",
                          backgroundColor: AppColors.greencolor,
                          colorText: Colors.white);
                    },
                    text: 'Done',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}














 // // 🟩 حقل FROM
              // CustomFormField(
              //   controller: controller.fromController,
              //   hintText: 'From ',
              //   icon: Icons.my_location,
              // ),
              // // 🟥 حقل TO
              // Padding(
              //   padding: EdgeInsetsDirectional.only(
              //       top: screenWidth(20), bottom: screenWidth(20)),
              //   child: CustomFormField(
              //     controller: controller.toController,
              //     hintText: 'To ',
              //     icon: Icons.location_on_outlined,
              //     onChanged: controller.onSearchChanged,
              //   ),
              // ),