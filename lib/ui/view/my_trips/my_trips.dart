import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/custom_widget/text_custom.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';
import 'package:roxio_taxi/ui/view/my_trips/my_trips_controller.dart';

class LastTripView extends StatelessWidget {
  MyTripsController controller = Get.put(MyTripsController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.withcolor,
      appBar: AppBar(
        backgroundColor: AppColors.maincolor,
        elevation: 0,
        title: CustomText(
          text: 'Last Trips',
          color: AppColors.withcolor,
          styleType: TextStyleType.TITLE,
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: EdgeInsetsDirectional.all(screenWidth(30)),
        itemCount: controller.trips.length,
        separatorBuilder: (_, __) => SizedBox(height: 12),
        itemBuilder: (context, index) {
          final trip = controller.trips[index];
          return Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.withcolor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.shadwocolor,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // خط الاتجاه: من -> إلى
                Row(
                  children: [
                    Icon(Icons.radio_button_checked,
                        color: AppColors.greencolor, size: 16),
                    SizedBox(width: screenWidth(35)),
                    CustomText(
                      styleType: TextStyleType.SMAL,
                      fontSize: screenWidth(40),
                      text: trip['from']!,
                    ),
                    Spacer(),
                    Icon(Icons.arrow_forward_rounded,
                        color: AppColors.maincolor),
                    Spacer(),
                    CustomText(
                      fontSize: screenWidth(40),
                      text: trip['to']!,
                      styleType: TextStyleType.SMAL,
                    ),
                    SizedBox(width: screenWidth(35)),
                    Icon(Icons.location_on, color: Colors.redAccent, size: 18),
                  ],
                ),
                SizedBox(height: screenWidth(20)),
                // تاريخ الرحلة
                Row(
                  children: [
                    Icon(Icons.calendar_today,
                        size: screenWidth(20), color: AppColors.maincolor),
                    SizedBox(width: screenWidth(35)),
                    CustomText(
                      fontSize: screenWidth(40),
                      text: trip['date']!,
                      styleType: TextStyleType.SMAL,
                    ),
                  ],
                ),
                SizedBox(height: screenWidth(25)),
                // الانطلاق والوصول
                Row(
                  children: [
                    Icon(Icons.departure_board,
                        size: screenWidth(20), color: AppColors.maincolor),
                    CustomText(
                      text: 'departure: ${trip['departure']}'!,
                      styleType: TextStyleType.SMAL,
                    ),
                    Spacer(),
                    Icon(Icons.access_time_filled,
                        size: screenWidth(20), color: AppColors.maincolor),
                    CustomText(
                      text: 'arrival: ${trip['arrival']}'!,
                      styleType: TextStyleType.SMAL,
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
