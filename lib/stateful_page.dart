import 'package:flutter/material.dart';
import 'stateless_page.dart';

class StatefulPage extends StatefulWidget {
  @override
  _StatefulPageState createState() => _StatefulPageState();
}

class _StatefulPageState extends State<StatefulPage> {
  int counter = 0;

  void tambah() {
    setState(() {
      counter++;
    });
  }

  void kurang() {
    setState(() {
      counter--;
    });
  }

  void reset() {
    setState(() {
      counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Stateful Page"),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            onPressed: reset,
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.touch_app, size: 60, color: Colors.green),

            SizedBox(height: 10),

            Text("Counter Value", style: TextStyle(fontSize: 20)),

            SizedBox(height: 10),

            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                "$counter",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: kurang,
                  child: Text("-"),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: tambah,
                  child: Text("+"),
                ),
              ],
            ),

            SizedBox(height: 15),

            ElevatedButton.icon(
              onPressed: reset,
              icon: Icon(Icons.refresh),
              label: Text("Reset Counter"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
            ),

            SizedBox(height: 20),

            // 🔥 Navigasi balik
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StatelessPage()),
                );
              },
              icon: Icon(Icons.arrow_back),
              label: Text("Kembali ke Stateless Page"),
            ),
          ],
        ),
      ),
    );
  }
}