import 'package:flutter/material.dart';
import 'home.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

  TextEditingController user = TextEditingController();

  login() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("user", user.text);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green.shade50,

      body: Center(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Icon(Icons.shield, size: 80, color: Colors.green),

              SizedBox(height: 15),

              // 🟢 SYSTEM TITLE (NEW)
              Text(
                "RubberGuard",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.green[800],
                ),
              ),

              SizedBox(height: 8),

              Text(
                "Real-Time National Pestalotiopsis Disease\nMonitoring and Mapping System",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.green[700],
                ),
              ),

              SizedBox(height: 30),

              // USER INPUT
              TextField(
                controller: user,
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),

              SizedBox(height: 20),

              // LOGIN BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: EdgeInsets.all(15),
                  ),
                  onPressed: login,
                  child: Text("Login"),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}