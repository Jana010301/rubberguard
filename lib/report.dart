import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ReportPage extends StatefulWidget {
  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  TextEditingController description = TextEditingController();

  String selectedLocation = "Butuan City";
  String severity = "Low";

  List<String> locations = [
    "Butuan City",
    "Cabadbaran City",
    "Nasipit",
    "Buenavista",
    "Carmen",
    "Magallanes",
    "Tubay",
    "Jabonga",
    "Kitcharao",
    "Las Nieves",
  ];

  saveReport() async {
    if (description.text.trim().length < 10) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Description must be at least 10 characters")),
      );
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> reports = prefs.getStringList("reports") ?? [];

    reports.add(jsonEncode({
      "location": selectedLocation,
      "description": description.text.trim(),
      "severity": severity,
      "date": DateTime.now().toString(),
    }));

    await prefs.setStringList("reports", reports);

    description.clear();
    severity = "Low";
    selectedLocation = "Butuan City";
    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Report Saved Successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("Add Disease Report"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: selectedLocation,
              decoration: InputDecoration(
                labelText: "Select Location",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.location_on),
              ),
              items: locations.map((loc) {
                return DropdownMenuItem(
                  value: loc,
                  child: Text(loc),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedLocation = value!;
                });
              },
            ),

            SizedBox(height: 15),

            TextField(
              controller: description,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Disease Description",
                hintText: "Example: Brown leaf spots observed on rubber leaves",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.description),
              ),
            ),

            SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: severity,
              decoration: InputDecoration(
                labelText: "Severity Level",
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.warning),
              ),
              items: ["Low", "Moderate", "High"].map((level) {
                return DropdownMenuItem(
                  value: level,
                  child: Text(level),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  severity = value!;
                });
              },
            ),

            SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: EdgeInsets.all(15),
                ),
                onPressed: saveReport,
                child: Text("Save Report"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}