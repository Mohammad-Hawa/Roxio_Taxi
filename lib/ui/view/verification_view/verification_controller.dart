import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roxio_taxi/ui/view/home_view/home_view.dart';

class VerificationController extends GetxController {
  final TextEditingController pinController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void submitCode() {
    if (formKey.currentState!.validate()) {
      Get.to(HomeView());
    }
  }

  @override
  void onClose() {
    pinController.dispose();
    super.onClose();
  }
}
