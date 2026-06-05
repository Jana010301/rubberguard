import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'report.dart';
import 'reports_list.dart';
import 'login.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,

      appBar: AppBar(
        title: Text("RubberGuard"),
        backgroundColor: Colors.green,
        centerTitle: true,

        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              SharedPreferences prefs =
                  await SharedPreferences.getInstance();

              // clear saved login (optional)
              await prefs.remove("user");

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // 🟢 HEADER CARD
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green, Colors.lightGreen],
                ),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Welcome 👋",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    "RubberGuard Disease Monitoring System",
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // 🟩 ADD REPORT CARD
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.add_circle, color: Colors.green, size: 35),
                title: Text("Add Disease Report"),
                subtitle: Text("Record new pest/disease data"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ReportPage()),
                  );
                },
              ),
            ),

            SizedBox(height: 10),

            // 🟦 VIEW REPORTS CARD
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              child: ListTile(
                leading: Icon(Icons.list_alt, color: Colors.blue, size: 35),
                title: Text("View Reports"),
                subtitle: Text("See saved disease reports"),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ReportsListPage()),
                  );
                },
              ),
            ),

          ],
        ),
      ),
    );
  }
}