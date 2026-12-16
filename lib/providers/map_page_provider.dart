import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:latlong2/latlong.dart';

class MapPageProvider extends ChangeNotifier {
  List<dynamic> features = [];

  int selectedIndex = -1;

  bool isLoading = true;

  Future<void> loadGeoJson() async {
    try {
      String jsonString = await rootBundle.loadString(
        "lib/assets/ConstituenciesAndhraPradesh.geojson",
      );

      Map<String, dynamic> data = json.decode(jsonString);

      features = data["features"];

      isLoading = false;

      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  void selectPolygon(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  List<LatLng> getPolygonPoints(dynamic feature) {
    List coordinates =
    feature["geometry"]["coordinates"][0];

    return coordinates.map<LatLng>((point) {
      return LatLng(
        point[1].toDouble(),
        point[0].toDouble(),
      );
    }).toList();
  }

  String getName(dynamic feature) {
    return feature["properties"]["ac_name"] ??
        feature["properties"]["AC_NAME"] ??
        "";
  }
}