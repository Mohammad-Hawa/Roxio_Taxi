import 'package:bot_toast/bot_toast.dart';
import 'package:location/location.dart' as loc;
import 'package:geocoding/geocoding.dart' as geo;
import 'package:roxio_taxi/ui/shared/utils.dart';

class LocationService {
  loc.Location location = loc.Location();
  late bool _serviceEnabled;
  late loc.PermissionStatus _permissionGranted;
  late loc.LocationData _locationData;

  Future<void> initLocationService() async {
    _serviceEnabled = await location.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await location.requestService();
      if (!_serviceEnabled) return;
    }

    _permissionGranted = await location.hasPermission();
    if (_permissionGranted == loc.PermissionStatus.denied) {
      _permissionGranted = await location.requestPermission();
      if (_permissionGranted != loc.PermissionStatus.granted) return;
    }

    _locationData = await location.getLocation();
  }

  Future<loc.LocationData?> getLocationData() async {
    await initLocationService();
    return _locationData;
  }

  // تحويل الإحداثيات إلى اسم المكان مع معالجة الأخطاء
  Future<geo.Placemark?> getLocationInfo(loc.LocationData locationData,
      {bool showLoader = false}) async {
    if (showLoader) customLoader();

    if (locationData.latitude == null || locationData.longitude == null) {
      if (showLoader) BotToast.closeAllLoading();
      print("+++++++++++++++++++++++++++++++++++Error: latitude or longitude is null");
      return null;
    }

    try {
      List<geo.Placemark> placemarks = await geo.placemarkFromCoordinates(
          locationData.latitude!, locationData.longitude!);

      if (showLoader) BotToast.closeAllLoading();

      if (placemarks.isNotEmpty) {
        return placemarks.first;
      } else {
        print("+++++++++++++++++++++++++++++++++No placemarks found for coordinates");
        return null;
      }
    } catch (e, stacktrace) {
      if (showLoader) BotToast.closeAllLoading();
      print("++++++++++++++++++++++++++++++++++Error in placemarkFromCoordinates: $e");
      print(stacktrace);
      return null;
    }
  }
}
