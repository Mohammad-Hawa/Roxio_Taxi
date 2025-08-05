import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PayTicketController extends GetxController {
  late RxString formattedDate;
  late RxString formattedTime;
  RxBool isShowQR = false.obs;
  RxBool isPaymentConfirmed = false.obs;
  RxString paymentData = ''.obs;

  @override
  void onInit() {
    DateTime now = DateTime.now();
    formattedDate = DateFormat('MMMM d, yyy').format(now).obs;
    formattedTime = DateFormat('hh:mm a').format(now).obs;
    super.onInit();
  }

  void generatePaymentData() {
    paymentData.value = "BankTransfer:123456789";
  }
}
