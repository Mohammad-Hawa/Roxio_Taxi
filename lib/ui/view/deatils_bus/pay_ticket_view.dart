import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/shared_widget/custom_button.dart';
import 'package:roxio_taxi/ui/view/deatils_bus/PinVerificationDialog.dart';
import 'pay_ticket_controller.dart';

class PayTicketView extends StatelessWidget {
  final PayTicketController controller = Get.put(PayTicketController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          centerTitle: true,
          title: Text('Payment', style: TextStyle(color: Colors.white)),
          backgroundColor: AppColors.maincolor,
        ),
        body: Padding(
          padding: EdgeInsets.all(16.0),
          child: Obx(
            () => Column(
              children: [
                // تفاصيل الرحلة
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  elevation: 5,
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      children: [
                        Text('Your ride is',
                            style: TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 10),
                        Text('SYP 100',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            )),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.calendar_today, size: 16),
                            SizedBox(width: 5),
                            Text('${controller.formattedDate}'),
                            SizedBox(width: 15),
                            Icon(Icons.access_time, size: 16),
                            SizedBox(width: 5),
                            Text('${controller.formattedTime}'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // اختيار طريقة الدفع
                ToggleButtons(
                  isSelected: [
                    !controller.isShowQR.value,
                    controller.isShowQR.value
                  ],
                  onPressed: (index) {
                    controller.isShowQR.value = index == 1;
                    if (controller.isShowQR.value)
                      controller.isPaymentConfirmed.value = false;
                  },
                  borderRadius: BorderRadius.circular(10),
                  selectedColor: Colors.white,
                  fillColor: AppColors.maincolor,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Row(
                        children: [
                          Icon(Icons.attach_money),
                          SizedBox(width: 5),
                          Text("Cash"),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Row(
                        children: [
                          Icon(Icons.qr_code),
                          SizedBox(width: 5),
                          Text("QR Bank"),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 20),

                // زر "تأكيد الدفع" يظهر عند اختيار "QR Bank"
                if (controller.isShowQR.value)
                  CustomButton(
                      ontap: () {
                        showDialog(
                          context: context,
                          builder: (context) =>
                              PinVerificationDialog(onVerified: () {
                            controller.isPaymentConfirmed.value = true;
                            controller.generatePaymentData();
                          }),
                        );
                      },
                      text: "Sure ?"),

                SizedBox(height: 20),

                // عرض QR بعد التحقق
                if (controller.isShowQR.value &&
                    controller.isPaymentConfirmed.value)
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    elevation: 5,
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        children: [
                          QrImageView(
                            data: controller.paymentData.value,
                            version: QrVersions.auto,
                            size: 200.0,
                          ),
                          SizedBox(height: 10),
                          Text('Scan the QR code in the bus',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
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
