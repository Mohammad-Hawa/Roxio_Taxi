import 'package:flutter/material.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';

import 'package:flutter/material.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';

class CustomFormField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final IconData? icon;
  final bool readOnly;
  final void Function(String)? onChanged;

  const CustomFormField({
    Key? key,
    this.controller,
    required this.hintText,
    this.icon,
    this.readOnly = false,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.withcolor,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadwocolor,
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextFormField(
        readOnly: readOnly,
        controller: controller,
        onChanged: onChanged,
        style: TextStyle(color: AppColors.maincolor, fontSize: screenWidth(25)),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: AppColors.maincolor),
          hintText: hintText,
          hintStyle: TextStyle(
            color: AppColors.maincolor.withOpacity(0.6),
          ),
          filled: true,
          fillColor: AppColors.withcolor,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none, // حتى لا يظهر الحد الافتراضي
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }
}
