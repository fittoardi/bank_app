import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'main_page.dart'; // Menghubungkan ke MainPage

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug di pojok kanan
      title: 'Mobile Banking App',
      
      // Mengatur Tema Aplikasi
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: Color(0xFF003366),
        scaffoldBackgroundColor: Color(0xFFF5F7FA), // Warna latar default abu muda
        
        // Mengatur Font Global jadi Poppins
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
        
        // Mengatur warna App Bar default
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: GoogleFonts.poppins(
            color: Colors.black, 
            fontSize: 18, 
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      
      // Halaman pertama yang dibuka
      home: MainPage(), 
    );
  }
}