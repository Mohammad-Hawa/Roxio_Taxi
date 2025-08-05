import 'package:get/get.dart';

class MyTripsController extends GetxController {
  final RxList<Map<String, String>> trips = [
    {
      'from': 'Sparkvill Ave 111',
      'to': 'Wilson Terrace 219 W',
      'date': '2025-04-09',
      'departure': '08:30 AM',
      'arrival': '11:30 AM',
    },
    {
      'from': 'Wilson Terrace 219 W',
      'to': 'Sparkvill Ave 111',
      'date': '2025-04-08',
      'departure': '04:00 PM',
      'arrival': '06:30 PM',
    },
    {
      'from': 'Upton St. 99',
      'to': 'Wilson Terrace 219 W',
      'date': '2025-04-06',
      'departure': '09:45 AM',
      'arrival': '01:15 PM',
    },
  ].obs;
}
