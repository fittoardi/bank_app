import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AccountScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 40),
            CircleAvatar(radius: 50, backgroundColor: Color(0xFF003366), child: Icon(Icons.person, size: 50, color: Colors.white)),
            SizedBox(height: 15),
            Text("User Bank", style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold)),
            Text("user@bank.com", style: TextStyle(color: Colors.grey)),
            SizedBox(height: 40),
            ListTile(leading: Icon(Icons.settings), title: Text("Pengaturan")),
            ListTile(leading: Icon(Icons.help), title: Text("Bantuan")),
            ListTile(leading: Icon(Icons.logout, color: Colors.red), title: Text("Keluar", style: TextStyle(color: Colors.red))),
          ],
        ),
      ),
    );
  }
}