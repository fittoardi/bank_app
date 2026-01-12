import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../data_dummy.dart';
import '../service/bank_service.dart';

class TransferScreen extends StatefulWidget {
  @override
  _TransferScreenState createState() => _TransferScreenState();
}

class _TransferScreenState extends State<TransferScreen> {
  // Controller Input
  final _rekController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  // State Dropdown & Biaya
  String? _selectedBank;
  int _adminFee = 6500; // Default biaya admin beda bank
  bool _isLoading = false;

  final BankService _bankService = BankService();
  final formatter = NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0);

  // Fungsi untuk menampilkan Konfirmasi sebelum kirim
  void _showConfirmationDialog() {
    final amount = int.tryParse(_amountController.text) ?? 0;
    
    if (_selectedBank == null) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Pilih Bank Tujuan dulu")));
      return;
    }
    if (_rekController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Masukkan Nomor Rekening")));
      return;
    }
    if (amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Masukkan Nominal Valid")));
      return;
    }

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          height: 320,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: Container(width: 50, height: 5, color: Colors.grey[300])),
              SizedBox(height: 20),
              Text("Konfirmasi Transfer", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              _buildRowDetail("Bank Tujuan", _selectedBank!),
              _buildRowDetail("No. Rekening", _rekController.text),
              _buildRowDetail("Nominal", formatter.format(amount)),
              _buildRowDetail("Biaya Admin", formatter.format(_adminFee)),
              Divider(),
              _buildRowDetail("Total Bayar", formatter.format(amount + _adminFee), isBold: true),
              Spacer(),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF003366),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    Navigator.pop(context); // Tutup Dialog
                    _processTransfer(amount); // Jalankan Proses
                  },
                  child: Text("Konfirmasi & Kirim", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRowDetail(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.poppins(color: Colors.grey)),
          Text(value, style: GoogleFonts.poppins(fontWeight: isBold ? FontWeight.bold : FontWeight.w500, fontSize: isBold ? 16 : 14)),
        ],
      ),
    );
  }

  // Proses Transfer dengan Simulasi Loading
  void _processTransfer(int amount) async {
    setState(() {
      _isLoading = true;
    });

    // Panggil Service (Simulasi API)
    final result = await _bankService.transferBedaBank(
      _selectedBank!, 
      _rekController.text, 
      amount, 
      _adminFee
    );

    setState(() {
      _isLoading = false;
    });

    if (result['status']) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Transaksi Berhasil!")));
      Navigator.pop(context); // Kembali ke Home
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(backgroundColor: Colors.red, content: Text(result['message'])));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Transfer Antar Bank", style: GoogleFonts.poppins(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // PILIH BANK (DROPDOWN)
                Text("Bank Tujuan", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      isExpanded: true,
                      hint: Text("Pilih Bank", style: GoogleFonts.poppins(color: Colors.grey)),
                      value: _selectedBank,
                      items: BankData.listBank.map((String bank) {
                        return DropdownMenuItem<String>(
                          value: bank,
                          child: Row(
                            children: [
                              Icon(Icons.account_balance, color: Color(0xFF003366), size: 20),
                              SizedBox(width: 10),
                              Text(bank, style: GoogleFonts.poppins()),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        setState(() {
                          _selectedBank = val;
                        });
                      },
                    ),
                  ),
                ),

                SizedBox(height: 20),

                // INPUT NO REKENING
                Text("Nomor Rekening", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                TextField(
                  controller: _rekController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: "Contoh: 1234567890",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),

                SizedBox(height: 20),

                // INPUT NOMINAL
                Text("Nominal Transfer", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                TextField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    prefixText: "Rp ",
                    hintText: "0",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),

                SizedBox(height: 10),
                // INFO BIAYA ADMIN
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.blue, size: 20),
                      SizedBox(width: 10),
                      Text("Biaya Admin: Rp 6.500", style: GoogleFonts.poppins(color: Colors.blue, fontSize: 12)),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // CATATAN
                Text("Catatan (Opsional)", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                TextField(
                  controller: _noteController,
                  decoration: InputDecoration(
                    hintText: "Berita Transfer",
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                
                SizedBox(height: 100), // Spasi bawah agar tombol tidak tertutup
              ],
            ),
          ),

          // TOMBOL KIRIM DI BAWAH
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -5))],
              ),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF003366),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  // Jika sedang loading, tombol mati
                  onPressed: _isLoading ? null : _showConfirmationDialog,
                  child: _isLoading 
                    ? CircularProgressIndicator(color: Colors.white)
                    : Text("Lanjut", style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}