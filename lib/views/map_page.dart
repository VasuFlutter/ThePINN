import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:provider/provider.dart';
import 'package:latlong2/latlong.dart';

import '../providers/map_page_provider.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  final MapController controller = MapController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<MapPageProvider>().loadGeoJson();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MapPageProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return Scaffold(
          body: Stack(
            children: [
              FlutterMap(
                mapController: controller,

                options: MapOptions(
                  initialCenter:
                  const LatLng(16.5062, 80.5502),
                  initialZoom: 7,
                ),

                children: [
                  TileLayer(
                    urlTemplate:
                    "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                  ),

                  PolygonLayer(
                    polygons: List.generate(
                      provider.features.length,
                          (index) {
                        var feature =
                        provider.features[index];

                        return Polygon(
                          points:
                          provider.getPolygonPoints(
                              feature),

                          borderStrokeWidth: 1,

                          borderColor: Colors.black,

                          color:
                          provider.selectedIndex ==
                              index
                              ? Colors.red
                              .withOpacity(
                            0.5,
                          )
                              : Colors.blue
                              .withOpacity(
                            0.3,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              ListView.builder(
                itemCount: provider.features.length,

                itemBuilder: (context, index) {
                  var feature =
                  provider.features[index];

                  return SizedBox(
                    height: 0,
                    child: InkWell(
                      onTap: () {
                        provider.selectPolygon(index);

                        controller.move(
                          provider
                              .getPolygonPoints(
                            feature,
                          )[0],
                          9,
                        );

                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(
                          SnackBar(
                            content: Text(
                              provider.getName(
                                feature,
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),

              Positioned(
                bottom: 20,
                right: 20,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  child: const Text("Close"),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}