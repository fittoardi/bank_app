import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class QrisScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 250,
                  height: 250,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(child: Container(height: 2, color: Colors.red)),
                ),
                SizedBox(height: 20),
                Text("Scan QRIS", style: GoogleFonts.poppins(color: Colors.white, fontSize: 18)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}