import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../data_dummy.dart';

class PaymentScreen extends StatelessWidget {
  final String title;
  final List<Map<String, String>> items;

  const PaymentScreen({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: GoogleFonts.poppins(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(20),
        itemCount: items.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.only(bottom: 15),
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: EdgeInsets.all(15),
              leading: Container(
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Color(0xFF003366).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.payment, color: Color(0xFF003366)),
              ),
              title: Text(items[index]['name']!, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
              trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
              onTap: () {
                _showPaymentDialog(context, items[index]['name']!);
              },
            ),
          );
        },
      ),
    );
  }

  void _showPaymentDialog(BuildContext context, String itemName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Konfirmasi"),
        content: Text("Bayar $itemName seharga Rp 50.000?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Batal")),
          TextButton(
            onPressed: () {
              // LOGIKA: Kurangi saldo dan catat transaksi
              BankData.addTransaction("Bayar $itemName", 50000, false);
              
              Navigator.pop(context); // Tutup Dialog
              Navigator.pop(context); // Kembali ke Home
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Berhasil!")));
            },
            child: Text("Bayar"),
          ),
        ],
      ),
    );
  }
}