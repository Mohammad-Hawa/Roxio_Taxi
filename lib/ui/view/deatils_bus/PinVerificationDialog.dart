import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';

class PinVerificationDialog extends StatefulWidget {
  final VoidCallback onVerified;

  const PinVerificationDialog({required this.onVerified});

  @override
  _PinVerificationDialogState createState() => _PinVerificationDialogState();
}

class _PinVerificationDialogState extends State<PinVerificationDialog> {
  final TextEditingController pinController = TextEditingController();
  int remainingAttempts = 3; // عدد المحاولات المبدئية
  bool isObscure = true; // لتمكين/إيقاف إظهار الرمز

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("أدخل رمز PIN للتحقق"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // حقل PIN
          TextField(
            controller: pinController,
            obscureText: isObscure,
            maxLength: 4,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'أدخل رمز PIN من 4 أرقام',
            ),
          ),
          SizedBox(height: 10),
          // عرض عدد المحاولات المتبقية
          Text("المحاولات المتبقية: $remainingAttempts"),
        ],
      ),
      actions: [
        // زر إلغاء
        TextButton(
          onPressed: () {
            Navigator.pop(context); // إغلاق النافذة
          },
          child: Text(
            "إلغاء",
            style: TextStyle(color: AppColors.maincolor),
          ),
        ),
        // زر تأكيد
        TextButton(
          onPressed: () {
            if (pinController.text.length == 4) {
              Navigator.pop(context);
              widget.onVerified(); // إتمام التحقق بنجاح
            } else {
              remainingAttempts--; // تقليص عدد المحاولات
              if (remainingAttempts > 0) {
                Get.snackbar(
                  "خطأ",
                  "رمز PIN غير صحيح. المحاولات المتبقية: $remainingAttempts",
                  backgroundColor: Colors.red.shade200,
                );
              } else {
                Get.snackbar(
                  "خطأ",
                  "تم قفل المحاولات. يرجى المحاولة لاحقًا.",
                  backgroundColor: AppColors.maincolor,
                );
                Navigator.pop(context); // إغلاق النافذة بعد فشل المحاولات
              }
            }
          },
          child: Text(
            "تأكيد",
            style: TextStyle(color: AppColors.maincolor),
          ),
        ),
        // زر لتمكين/إيقاف إظهار الرمز
        IconButton(
          icon: Icon(
            isObscure ? Icons.visibility_off : Icons.visibility,
            color: AppColors.maincolor,
          ),
          onPressed: () {
            setState(() {
              isObscure = !isObscure; // تبديل حالة إخفاء/إظهار الرمز
            });
          },
        ),
      ],
    );
  }
}
