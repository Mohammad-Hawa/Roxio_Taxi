import 'package:google_maps_flutter/google_maps_flutter.dart';

class Bus {
  final String id;
  final String number;
  LatLng location;

  Bus({
    required this.id,
    required this.number,
    required this.location,
  });
}

class BusStation {
  final String id;
  final String name;
  final LatLng location;

  BusStation({
    required this.id,
    required this.name,
    required this.location,
  });
}