import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../data_dummy.dart';

class HistoryScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final formatter = NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0);

    return Scaffold(
      appBar: AppBar(title: Text("Riwayat Transaksi"), automaticallyImplyLeading: false),
      body: ListView.separated(
        padding: EdgeInsets.all(20),
        itemCount: BankData.transactions.length,
        separatorBuilder: (context, index) => Divider(),
        itemBuilder: (context, index) {
          final tx = BankData.transactions[index];
          return ListTile(
            leading: Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: tx.isIncome ? Colors.green[50] : Colors.red[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                tx.isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                color: tx.isIncome ? Colors.green : Colors.red,
              ),
            ),
            title: Text(tx.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
            subtitle: Text(tx.date),
            trailing: Text(
              (tx.isIncome ? "+ " : "- ") + formatter.format(int.parse(tx.amount)),
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                color: tx.isIncome ? Colors.green : Colors.red,
              ),
            ),
          );
        },
      ),
    );
  }
}