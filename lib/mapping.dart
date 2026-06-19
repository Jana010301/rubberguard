import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MappingPage extends StatelessWidget {
  Color getSeverityColor(String severity) {
    if (severity == "High") return Colors.red;
    if (severity == "Moderate") return Colors.orange;
    return Colors.green;
  }

  final List<Map<String, dynamic>> sampleReports = [
    {
      "location": "Butuan City",
      "description": "Leaf spot detected",
      "severity": "High",
      "lat": 8.9475,
      "lng": 125.5406,
    },
    {
      "location": "Cabadbaran City",
      "description": "Possible Pestalotiopsis infection",
      "severity": "Moderate",
      "lat": 9.1226,
      "lng": 125.5355,
    },
    {
      "location": "Nasipit",
      "description": "Mild symptoms reported",
      "severity": "Low",
      "lat": 8.9692,
      "lng": 125.2947,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Online Monitoring Map"),
        backgroundColor: Colors.green,
      ),
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(8.9475, 125.5406),
          initialZoom: 9,
        ),
        children: [
          TileLayer(
            urlTemplate:
                "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
            userAgentPackageName: 'com.example.rubberguard',
          ),

          MarkerLayer(
            markers: sampleReports.map((report) {
              return Marker(
                point: LatLng(report["lat"], report["lng"]),
                width: 80,
                height: 80,
                child: Tooltip(
                  message:
                      "${report["location"]}\nSeverity: ${report["severity"]}",
                  child: Icon(
                    Icons.location_on,
                    color: getSeverityColor(report["severity"]),
                    size: 40,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}