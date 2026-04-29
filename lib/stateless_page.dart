import 'package:flutter/material.dart';
import 'stateful_page.dart';

class StatelessPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Stateless Page"),
        backgroundColor: Colors.blue,
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Header
          Row(
            children: [
              Icon(Icons.home, size: 40, color: Colors.blue),
              SizedBox(width: 10),
              Text(
                "Welcome 👋",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ],
          ),

          SizedBox(height: 20),

          // Card 1
          Card(
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ListTile(
              leading: Icon(Icons.person, color: Colors.blue),
              title: Text("Zakwan Diaul Ikhsan"),
              subtitle: Text("Mahasiswa Sistem Informasi Universitas Ahmad Dahlan"),
            ),
          ),

          SizedBox(height: 10),

          // Card 2
          Card(
            elevation: 5,
            child: ListTile(
              leading: Icon(Icons.email, color: Colors.red),
              title: Text("Email"),
              subtitle: Text("2400016091@webmail.uad.ac.id"),
            ),
          ),

          SizedBox(height: 15),

          // Info Box
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(Icons.info, color: Colors.blue),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Ini adalah contoh halaman Stateless tanpa gambar tapi tetap menarik.",
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          // Button Navigasi
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(vertical: 12),
              backgroundColor: Colors.blue,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => StatefulPage()),
              );
            },
            icon: Icon(Icons.arrow_forward),
            label: Text("Ke Halaman Stateful"),
          ),
        ],
      ),
    );
  }
}