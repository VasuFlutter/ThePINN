import 'package:latlong2/latlong.dart';

class ConstituencyPolygon {
  final String name;
  final String district;
  final List<LatLng> points;

  bool isSelected;

  ConstituencyPolygon({
    required this.name,
    required this.district,
    required this.points,
    this.isSelected = false,
  });

  LatLng get center {
    double lat = 0;
    double lng = 0;

    for (var point in points) {
      lat += point.latitude;
      lng += point.longitude;
    }

    return LatLng(
      lat / points.length,
      lng / points.length,
    );
  }
}