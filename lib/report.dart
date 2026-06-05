import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ReportPage extends StatefulWidget {
  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {

  TextEditingController location = TextEditingController();
  TextEditingController description = TextEditingController();

  saveReport() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    List<String> reports = prefs.getStringList("reports") ?? [];

    reports.add(jsonEncode({
      "location": location.text,
      "description": description.text,
    }));

    await prefs.setStringList("reports", reports);

    location.clear();
    description.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Report Saved")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text("Add Report"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: location,
              decoration: InputDecoration(
                labelText: "Location",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 15),

            TextField(
              controller: description,
              decoration: InputDecoration(
                labelText: "Description",
                border: OutlineInputBorder(),
              ),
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