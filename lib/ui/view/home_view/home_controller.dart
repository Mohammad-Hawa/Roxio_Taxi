import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:roxio_taxi/core/services/location_service.dart';
import 'package:roxio_taxi/ui/view/home_view/home_view.dart';

class HomeController extends GetxController {
  RxString address = ''.obs;
  final LocationService locationService = LocationService();
  var userLocation = Rxn<LatLng>();
  GoogleMapController? mapController;
  RxInt isselected = 0.obs;
  RxList<String> images = [
    'assets/image/png/Path 21.png',
    'assets/image/png/Path 20.png',
    'assets/image/png/Group 20.png',
  ].obs;
  RxList<String> cartype = ['Economy', 'Luxury', 'Family'].obs;
  @override
  void onInit() {
    super.onInit();
    getUserLocation();
  }

  void selectCar(int index) {
    isselected.value = index;
  }

  Future<void> getUserLocation() async {
    try {
      final locationData = await locationService.getLocationData();
      if (locationData != null &&
          locationData.latitude != null &&
          locationData.longitude != null) {
        userLocation.value =
            LatLng(locationData.latitude!, locationData.longitude!);
      }
      await geoloc(); // انتظر الانتهاء
    } catch (e) {
      print("Error getting location: $e");
    }
  }

  Future<void> geoloc() async {
    // استعمل actual locationData لو تريده:
    // final locationData = await locationService.getLocationData();

    // أو جرب الإحداثيات الثابتة للتأكد
    final fakeLocationData = LocationData.fromMap({
      "latitude": 40.7128,
      "longitude": -74.0060,
    });

    final place = await locationService.getLocationInfo(fakeLocationData);
    print("place: $place"); // تحقق من الناتج

    if (place != null) {
      final street = place.street ?? "شارع غير معروف";
      final city = place.locality ?? "مدينة غير معروفة";
      final fullAddress = "$street, $city";
      print("address.value: $fullAddress");
      address.value = fullAddress;
    } else {
      address.value = "❌ لم يتم العثور على الموقع";
    }
  }

  void goToMyLocation() {
    if (userLocation.value != null && mapController != null) {
      mapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: userLocation.value!,
            zoom: 16,
          ),
        ),
      );
    } else {
      print("❌ لم يتم تحميل الموقع بعد أو الخريطة غير جاهزة");
    }
  }


}
