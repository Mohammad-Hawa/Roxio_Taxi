import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:roxio_taxi/core/model/bust_model.dart';

class Screen extends StatefulWidget {
  const Screen({super.key});

  @override
  State<Screen> createState() => _MapViewState();
}

class _MapViewState extends State<Screen> {
  GoogleMapController? _mapController;
  final Location _location = Location();
  LatLng? _userLocation;
  BitmapDescriptor busicon = BitmapDescriptor.defaultMarker;
  // بيانات المحطة
  final BusStation station = BusStation(
    id: '1',
    name: 'المحطة المركزية',
    location: LatLng(34.7458, 36.715), // تم تعديل الموقع ليكون قريبًا من الباص
  );

  // بيانات الباص
  Bus bus = Bus(
    id: '1',
    number: '101',
    location: LatLng(34.74651829876627, 36.71476364135742), // نقطة بداية الباص
  );

  // نقاط مسار الباص (Polyline)
  final List<LatLng> busRoute = [
    LatLng(34.74651829876627, 36.71476364135742), // نقطة البداية
    LatLng(34.74432123508003, 36.71442769467831), // نقطة وسيطة
    LatLng(34.745838661608765, 36.71459902077913), // نقطة النهاية
  ];

  // PolylineId فريد لمسار الباص
  final String polylineId = 'bus_route';

  // Set لتخزين الـ Polylines
  Set<Polyline> polylines = {};

  int currentPointIndex = 0; // الفهرس الحالي لنقطة المسار
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _getUserLocation();
    // setmarker();
    _drawBusRoute(); // رسم مسار الباص عند بدء التطبيق

    _startBusMovement(); // بدء حركة الباص
  }

  @override
  void dispose() {
    _timer?.cancel(); // إلغاء الـ Timer عند إغلاق الصفحة
    super.dispose();
  }

  // الحصول على موقع المستخدم
  Future<void> _getUserLocation() async {
    try {
      final locationData = await _location.getLocation();
      setState(() {
        _userLocation = LatLng(locationData.latitude!, locationData.longitude!);
      });
    } catch (e) {
      print("Error getting location: $e");
    }
  }

  // void setmarker() {
  //   BitmapDescriptor.fromAssetImage(
  //     ImageConfiguration.empty,
  //     'assest/image/png/cab.png',
  //   ).then(
  //     (icon) {
  //       busicon = icon;
  //     },
  //   );
  // }

  // رسم مسار الباص
  void _drawBusRoute() {
    setState(() {
      polylines.add(
        Polyline(
          polylineId: PolylineId(polylineId),
          points: busRoute,
          color: Colors.blue, // لون الخط
          width: 5, // عرض الخط
        ),
      );
    });
  }

  // بدء حركة الباص
  void _startBusMovement() {
    const duration =
        Duration(milliseconds: 100); // تحديث الموقع كل 100 مللي ثانية
    _timer = Timer.periodic(duration, (timer) {
      if (currentPointIndex < busRoute.length - 1) {
        setState(() {
          // حساب الفرق بين النقاط
          double latDifference = busRoute[currentPointIndex + 1].latitude -
              busRoute[currentPointIndex].latitude;
          double lngDifference = busRoute[currentPointIndex + 1].longitude -
              busRoute[currentPointIndex].longitude;

          // تحريك الباص بخطوة صغيرة
          bus = Bus(
            id: bus.id,
            number: bus.number,
            location: LatLng(
              bus.location.latitude +
                  latDifference / 100, // تحريك خطوة صغيرة في الاتجاه الأفقي
              bus.location.longitude +
                  lngDifference / 100, // تحريك خطوة صغيرة في الاتجاه الرأسي
            ),
          );
          // إذا وصل الباص إلى النقطة التالية، انتقل إلى النقطة التالية في المسار
          if ((bus.location.latitude - busRoute[currentPointIndex + 1].latitude)
                      .abs() <
                  0.0001 &&
              (bus.location.longitude -
                          busRoute[currentPointIndex + 1].longitude)
                      .abs() <
                  0.0001) {
            currentPointIndex++;
          }
        });
      } else {
        timer.cancel(); // إيقاف الـ Timer عند الوصول إلى نهاية المسار
      }
    });
  }

  // الانتقال إلى موقع المستخدم
  void _moveToMyLocation() async {
    try {
      final locationData = await _location.getLocation();
      if (_mapController != null) {
        _mapController!.animateCamera(
          CameraUpdate.newLatLng(
              LatLng(locationData.latitude!, locationData.longitude!)),
        );
      }
    } catch (e) {
      print("Error getting location: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: (controller) => _mapController = controller,
            initialCameraPosition: const CameraPosition(
              target: LatLng(34.74576455409781, 36.7146285250783), // نقطة بداية
              zoom: 16,
            ),
            myLocationEnabled: true, // تمكين عرض موقع المستخدم
            myLocationButtonEnabled: false, // تعطيل زر الموقع الافتراضي
            zoomGesturesEnabled: true,
            zoomControlsEnabled: false,
            markers: {
              Marker(
                markerId: MarkerId(station.id),
                position: station.location,
                infoWindow: InfoWindow(title: station.name),
                icon: BitmapDescriptor.defaultMarkerWithHue(
                    BitmapDescriptor.hueRed), // استخدام الأيقونة المخصصة
              ),
              Marker(
                markerId: MarkerId(bus.id),
                position: bus.location,
                infoWindow: InfoWindow(title: 'Bus ${bus.number}'),
                icon: busicon, // استخدام الأيقونة المخصصة
              ),
            },
            polylines: polylines, // إضافة مسار الباص إلى الخريطة
            onTap: (LatLng location) {
              // طباعة الإحداثيات عند النقر على الخريطة
              print(
                  "النقطة التي تم النقر عليها: ${location.latitude}, ${location.longitude}");
            },
          ),
          Positioned(
            bottom: 20, // تحديد موقع الزر من الأسفل
            right: 20, // تحديد موقع الزر من اليمين
            child: FloatingActionButton(
              onPressed: _moveToMyLocation,
              child: Icon(Icons.location_on), // أيقونة الموقع
              backgroundColor: Colors.blue, // لون الزر
            ),
          ),
        ],
      ),
    );
  }
}
