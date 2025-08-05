import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:roxio_taxi/ui/shared/colors.dart';
import 'package:roxio_taxi/ui/shared/custom_widget/text_custom.dart';
import 'package:roxio_taxi/ui/shared/shared_widget/custom_button.dart';
import 'package:roxio_taxi/ui/shared/utils.dart';
import 'package:roxio_taxi/ui/view/deatils_bus/pay_ticket_view.dart';
import 'package:roxio_taxi/ui/view/home_view/custom_car/custom_car.dart';
import 'package:roxio_taxi/ui/view/home_view/home_controller.dart';
import 'package:roxio_taxi/ui/view/my_trips/my_trips.dart';
import 'package:roxio_taxi/ui/view/select_destination/select_destination_view.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});
  final HomeController controller = Get.put(HomeController(), permanent: true);
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        // appBar: AppBar(
        //   elevation: 0,
        //   centerTitle: true,
        //   backgroundColor: AppColors.maincolor,
        //   title: Text(
        //     'Trip View',
        //     style: TextStyle(color: AppColors.withcolor),
        //   ),
        //   automaticallyImplyLeading: false,
        // ),
        resizeToAvoidBottomInset: false,
        backgroundColor: AppColors.withcolor,
        body: Stack(
          children: [
            // الخريطة فقط داخل Obx لأنها تعتمد على userLocation
            Obx(() {
              if (controller.userLocation.value == null) {
                return const Center(child: CircularProgressIndicator());
              }

              return GoogleMap(
                zoomControlsEnabled: false,
                myLocationButtonEnabled: false,
                myLocationEnabled: true,
                onMapCreated: (controllerMap) {
                  controller.mapController = controllerMap;
                  controller.mapController!.animateCamera(
                    CameraUpdate.newCameraPosition(
                      CameraPosition(
                        target: controller.userLocation.value!,
                        zoom: 15,
                      ),
                    ),
                  );
                },
                initialCameraPosition: CameraPosition(
                  target: controller.userLocation.value!,
                  zoom: 15,
                ),
                markers: {},
                onTap: (LatLng location) {
                  print("$location");
                },
              );
            }),
            Positioned(
              top: screenWidth(8),
              left: screenWidth(15),
              child: Container(
                width: screenWidth(10),
                height: screenWidth(10),
                decoration: BoxDecoration(boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade500,
                    spreadRadius: 0.1,
                    blurRadius: 5,
                    offset: Offset(5, 5), // changes position of shadow
                  ),
                  BoxShadow(
                    color: Colors.grey.shade500,
                    spreadRadius: 0.1,
                    blurRadius: 5,
                    offset: Offset(-5, 0), // changes position of shadow
                  ),
                ], color: AppColors.withcolor, shape: BoxShape.circle),
                child: Icon(
                  Icons.menu,
                  size: screenWidth(15),
                ),
              ),
            ),
            Positioned(
              bottom: screenWidth(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  SizedBox(
                    width: screenWidth(1),
                    height: screenHeight(8),
                    child: ListView.builder(
                      padding:
                          EdgeInsetsDirectional.only(bottom: screenWidth(25)),
                      scrollDirection: Axis.horizontal,
                      itemCount: controller.images.length,
                      itemBuilder: (context, index) {
                        return Obx(() {
                          final isSelected =
                              controller.isselected.value == index;

                          return CustomCar(
                            isselected: isSelected,
                            ontap: () {
                              controller.selectCar(index);
                            },
                            imagecar: controller.images[index],
                            namecar: controller.cartype[index],
                          );
                        });
                      },
                    ),
                  ),
                  CustomButton(
                    ontap: () {
                      Get.to(PayTicketView());
                    },
                    text: 'Send Request',
                  )
                ],
              ),
            ),
            // Positioned(
            //   bottom: screenWidth(25),
            //   right: screenWidth(6),
            //   child: Column(
            //     children: [
            //       Row(
            //         children: [
            //           InkWell(
            //             onTap: () {
            //               Get.to(LastTripView());
            //             },
            //             child: Container(
            //               margin:
            //                   EdgeInsetsDirectional.only(end: screenWidth(3)),
            //               width: screenWidth(10),
            //               height: screenWidth(10),
            //               decoration: BoxDecoration(
            //                 shape: BoxShape.circle,
            //                 color: AppColors.withcolor,
            //               ),
            //               child: Center(
            //                 child: Icon(
            //                   Icons.watch_later_outlined,
            //                 ),
            //               ),
            //             ),
            //           ),
            //           InkWell(
            //             onTap: () {
            //               controller.goToMyLocation();
            //             },
            //             child: Container(
            //               width: screenWidth(10),
            //               height: screenWidth(10),
            //               decoration: BoxDecoration(
            //                 shape: BoxShape.circle,
            //                 color: AppColors.withcolor,
            //               ),
            //               child: Center(
            //                 child: Image.asset(
            //                   'assets/image/png/place.png',
            //                   width: screenWidth(
            //                       15), // كلما كبرت القيمة صغرت الصورة
            //                   height: screenWidth(15),
            //                   fit: BoxFit.contain,
            //                 ),
            //               ),
            //             ),
            //           ),
            //         ],
            //       ),
            //       InkWell(
            //         onTap: () async {
            //           await Get.to(SelectDestinationView());
            //         },
            //         child: Container(
            //           margin: EdgeInsetsDirectional.only(
            //               top: screenWidth(25), bottom: screenWidth(25)),
            //           padding:
            //               EdgeInsetsDirectional.only(start: screenWidth(25)),
            //           alignment: Alignment.topCenter,
            //           width: screenWidth(1.4),
            //           height: screenHeight(15),
            //           decoration: BoxDecoration(
            //             color: AppColors.withcolor,
            //             border: Border.all(width: 0.2),
            //             borderRadius: BorderRadius.circular(25),
            //           ),
            //           child: Column(
            //             crossAxisAlignment: CrossAxisAlignment.start,
            //             mainAxisAlignment: MainAxisAlignment.center,
            //             children: [
            //               // نغلف نص العنوان بـ Obx لمراقبة التغيرات في address
            //               CustomText(
            //                 text: 'From: Wilson Terrace 219 W',
            //                 fontSize: screenWidth(30),
            //               ),
            //               Row(
            //                 children: [
            //                   Container(
            //                     margin: EdgeInsetsDirectional.only(
            //                         end: screenWidth(55)),
            //                     width: screenWidth(35),
            //                     height: screenWidth(35),
            //                     decoration: BoxDecoration(
            //                         color: AppColors.greencolor,
            //                         shape: BoxShape.circle),
            //                   ),
            //                   CustomText(
            //                     text: 'Where To?',
            //                     styleType: TextStyleType.SUBTITLE,
            //                   ),
            //                 ],
            //               ),
            //             ],
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}

// void showCarSelectionBottomSheet(HomeController controller) {
//   Get.bottomSheet(
//     Container(
//       width: screenWidth(1),
//       height: screenHeight(4),
//       decoration: BoxDecoration(
//           color: AppColors.withcolor, borderRadius: BorderRadius.circular(25)),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.end,
//         children: [
//           SizedBox(
//             width: screenWidth(1),
//             height: screenHeight(8),
//             child: ListView.builder(
//               padding: EdgeInsetsDirectional.only(bottom: screenWidth(25)),
//               scrollDirection: Axis.horizontal,
//               itemCount: controller.images.length,
//               itemBuilder: (context, index) {
//                 return Obx(() {
//                   final isSelected = controller.isselected.value == index;

//                   return CustomCar(
//                     isselected: isSelected,
//                     ontap: () {
//                       controller.selectCar(index);
//                     },
//                     imagecar: controller.images[index],
//                     namecar: controller.cartype[index],
//                   );
//                 });
//               },
//             ),
//           ),
//           CustomButton(
//             ontap: () {
//               Get.to(PayTicketView());
//             },
//             text: 'Send Request',
//           )
//         ],
//       ),
//     ),
//     isDismissible: true,
//     backgroundColor: Colors.transparent,
//     shape: RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//     ),
//   );
// }
