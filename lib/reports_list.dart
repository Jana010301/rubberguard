import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class ReportsListPage extends StatefulWidget {
  @override
  State<ReportsListPage> createState() => _ReportsListPageState();
}

class _ReportsListPageState extends State<ReportsListPage> {

  List<Map<String, String>> reports = [];

  @override
  void initState() {
    super.initState();
    loadReports();
  }

  // 📥 LOAD REPORTS
  loadReports() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    List<String> data = prefs.getStringList("reports") ?? [];

    setState(() {
      reports = data
          .map((e) => Map<String, String>.from(jsonDecode(e)))
          .toList();
    });
  }

  // 🗑️ DELETE REPORT
  deleteReport(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    List<String> data = prefs.getStringList("reports") ?? [];

    data.removeAt(index);

    await prefs.setStringList("reports", data);

    loadReports(); // refresh UI
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Saved Reports"),
        backgroundColor: Colors.green,
      ),

      body: reports.isEmpty
          ? Center(
              child: Text(
                "No reports yet",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: reports.length,
              itemBuilder: (context, index) {

                final report = reports[index];

                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: ListTile(
                    leading: Icon(Icons.bug_report, color: Colors.red),

                    title: Text(
                      report["location"] ?? "",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Text(report["description"] ?? ""),

                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),

                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: Text("Delete Report?"),
                            content: Text("Are you sure you want to delete this report?"),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () {
                                  deleteReport(index);
                                  Navigator.pop(context);
                                },
                                child: Text("Delete"),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}