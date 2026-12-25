import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapTask extends StatelessWidget {
  const MapTask({super.key});

  final LatLng initialPosition = const LatLng(33.6844, 73.0479);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Flutter Map'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: FlutterMap(
        options: MapOptions(initialCenter: initialPosition, initialZoom: 13),

        children: [
          // Map
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          ),

          // Multiple Markers
          MarkerLayer(
            markers: [
              Marker(
                point: const LatLng(33.6844, 73.0479),
                width: 50,
                height: 50,
                child: const Icon(
                  Icons.location_pin,
                  color: Colors.red,
                  size: 40,
                ),
              ),

              Marker(
                point: const LatLng(33.7000, 73.0500),
                width: 50,
                height: 50,
                child: const Icon(
                  Icons.location_pin,
                  color: Colors.blue,
                  size: 40,
                ),
              ),

              Marker(
                point: const LatLng(33.6700, 73.0600),
                width: 50,
                height: 50,
                child: const Icon(
                  Icons.location_pin,
                  color: Colors.green,
                  size: 40,
                ),
              ),
            ],
          ),

          // Circle Shape
          CircleLayer(
            circles: [
              CircleMarker(
                point: const LatLng(33.6844, 73.0479),
                radius: 500,
                useRadiusInMeter: true,
                color: Colors.blue.withOpacity(0.2),
                borderColor: Colors.blue,
                borderStrokeWidth: 2,
              ),
            ],
          ),

          // Polygon Shape
          PolygonLayer(
            polygons: [
              Polygon(
                points: const [
                  LatLng(33.7000, 73.0400),
                  LatLng(33.7100, 73.0550),
                  LatLng(33.6950, 73.0650),
                ],
                color: Colors.green.withOpacity(0.3),
                borderColor: Colors.green,
                borderStrokeWidth: 3,
              ),
            ],
          ),

          // Polyline Shape
          PolylineLayer(
            polylines: [
              Polyline(
                points: const [
                  LatLng(33.6844, 73.0479),
                  LatLng(33.7000, 73.0500),
                  LatLng(33.6700, 73.0600),
                ],
                color: Colors.red,
                strokeWidth: 4,
              ),
            ],
          ),

          // Map Attribution
          RichAttributionWidget(
            attributions: [TextSourceAttribution('OpenStreetMap contributors')],
          ),
        ],
      ),
    );
  }
}
