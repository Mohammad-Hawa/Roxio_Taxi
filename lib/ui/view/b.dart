import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class BusMapSimulation extends StatefulWidget {
  @override
  State<BusMapSimulation> createState() => _BusMapSimulationState();
}

class _BusMapSimulationState extends State<BusMapSimulation> {
  Completer<GoogleMapController> _controller = Completer();
  BitmapDescriptor? busIcon;

  final LatLng startPoint = LatLng(34.7400, 36.7000);
  final LatLng endPoint = LatLng(34.7450, 36.7150);

  late List<LatLng> routePoints;
  int currentIndex = 0;
  Timer? _timer;

  Marker? movingBus;

  @override
  void initState() {
    super.initState();
    _loadBusIcon();
    _prepareRoute();
  }

  void _loadBusIcon() {
    busIcon = BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueOrange);
  }

  void _prepareRoute() {
    routePoints = [
      startPoint,
      LatLng(34.7410, 36.7020),
      LatLng(34.7425, 36.7070),
      LatLng(34.7435, 36.7100),
      LatLng(34.7440, 36.7125),
      endPoint,
    ];

    // نبدأ الحركة بعد تحميل النقاط
    Future.delayed(Duration(seconds: 1), () {
      _startBusMovement();
    });
  }

  void _startBusMovement() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) async {
      if (currentIndex < routePoints.length) {
        final GoogleMapController mapController = await _controller.future;
        LatLng newPosition = routePoints[currentIndex];

        setState(() {
          movingBus = Marker(
            markerId: MarkerId("bus"),
            position: newPosition,
            icon: busIcon ?? BitmapDescriptor.defaultMarker,
          );
        });

        // نحرك الكاميرا لمتابعة الباص
        mapController.animateCamera(
          CameraUpdate.newLatLng(newPosition),
        );

        currentIndex++;
      } else {
        _timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Set<Polyline> polylines = {
      Polyline(
        polylineId: PolylineId("route"),
        color: Colors.blue,
        width: 4,
        points: routePoints,
      )
    };

    Set<Marker> markers = {
      Marker(
        markerId: MarkerId("start"),
        position: startPoint,
        infoWindow: InfoWindow(title: "Start"),
      ),
      Marker(
        markerId: MarkerId("end"),
        position: endPoint,
        infoWindow: InfoWindow(title: "You"),
      ),
    };

    if (movingBus != null) {
      markers.add(movingBus!);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Bus Simulation"),
        automaticallyImplyLeading: false,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: startPoint, zoom: 14),
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
        markers: markers,
        polylines: polylines,
        myLocationEnabled: false,
        zoomControlsEnabled: false,
      ),
    );
  }
}
