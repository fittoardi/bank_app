import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../data_dummy.dart';
import '../widgets/balance_card.dart';
import '../widgets/action_button.dart';
import 'transfer_screen.dart'; // Menghubungkan ke Transfer Beda Bank
import 'payment_screen.dart'; // Menghubungkan ke Bayar & Top Up

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  
  // Fungsi format Rupiah agar rapi
  String formatRupiah(String amount) {
    final number = int.tryParse(amount);
    if (number == null) return amount;
    return NumberFormat.currency(locale: 'id', symbol: 'Rp ', decimalDigits: 0).format(number);
  }

  // Fungsi Refresh: Dipanggil setelah kembali dari halaman lain
  void refreshData() {
    setState(() {
      // Memaksa UI untuk render ulang dan mengambil saldo terbaru dari BankData
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F7FA), // Warna latar abu-abu muda
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await Future.delayed(Duration(seconds: 1));
            refreshData();
          },
          child: SingleChildScrollView(
            padding: EdgeInsets.all(20),
            physics: AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. HEADER (Sapaan User)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Halo, Sultan!", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14)),
                        Text("Selamat Datang", style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 18, color: Color(0xFF003366))),
                      ],
                    ),
                    Container(
                      padding: EdgeInsets.all(2),
                      decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white, border: Border.all(color: Colors.blue.shade100)),
                      child: CircleAvatar(
                        radius: 22,
                        backgroundColor: Color(0xFF003366),
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                    ),
                  ],
                ),
                
                SizedBox(height: 25),

                // 2. KARTU SALDO (Widget BalanceCard)
                BalanceCard(currentBalance: BankData.currentBalance),

                SizedBox(height: 25),

                // 3. MENU AKSI (Transfer, Bayar, Top Up)
                Container(
                  padding: EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: Offset(0,5))],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ActionButton(
                        icon: Icons.swap_horiz, 
                        label: "Transfer", 
                        color: Colors.blue.shade700,
                        onTap: () async {
                          // Tunggu sampai user kembali dari halaman Transfer
                          await Navigator.push(context, MaterialPageRoute(builder: (context) => TransferScreen()));
                          refreshData(); // Update saldo
                        }
                      ),
                      ActionButton(
                        icon: Icons.receipt_long, 
                        label: "Bayar", 
                        color: Colors.orange.shade700,
                        onTap: () async {
                          await Navigator.push(context, MaterialPageRoute(builder: (context) => 
                            PaymentScreen(title: "Pembayaran Tagihan", items: BankData.layananBayar ?? [])
                          ));
                          refreshData();
                        }
                      ),
                      ActionButton(
                        icon: Icons.account_balance_wallet, 
                        label: "Top Up", 
                        color: Colors.green.shade700,
                        onTap: () async {
                          await Navigator.push(context, MaterialPageRoute(builder: (context) => 
                            PaymentScreen(title: "Top Up E-Wallet", items: BankData.eWallets ?? [])
                          ));
                          refreshData();
                        }
                      ),
                      ActionButton(
                        icon: Icons.grid_view_rounded, 
                        label: "Lainnya", 
                        color: Colors.purple.shade700,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Fitur segera hadir!")));
                        }
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                // 4. JUDUL RIWAYAT
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Transaksi Terakhir", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF003366))),
                    TextButton(onPressed: (){}, child: Text("Lihat Semua"))
                  ],
                ),
                
                SizedBox(height: 10),

                // 5. LIST TRANSAKSI (Diambil dari BankData)
                BankData.transactions.isEmpty 
                ? Center(child: Text("Belum ada transaksi", style: TextStyle(color: Colors.grey))) 
                : ListView.builder(
                  shrinkWrap: true, // Agar tidak error di dalam SingleChildScrollView
                  physics: NeverScrollableScrollPhysics(), // Agar scroll ikut halaman utama
                  itemCount: BankData.transactions.length > 5 ? 5 : BankData.transactions.length, // Tampilkan max 5 saja
                  itemBuilder: (context, index) {
                    final tx = BankData.transactions[index];
                    return Container(
                      margin: EdgeInsets.only(bottom: 15),
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Colors.grey.shade100)
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: tx.isIncome ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              tx.isIncome ? Icons.arrow_downward : Icons.arrow_upward,
                              color: tx.isIncome ? Colors.green : Colors.red,
                              size: 20,
                            ),
                          ),
                          SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(tx.title, style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14)),
                                Text(tx.date, style: GoogleFonts.poppins(color: Colors.grey, fontSize: 12)),
                              ],
                            ),
                          ),
                          Text(
                            (tx.isIncome ? "+ " : "- ") + formatRupiah(tx.amount),
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.bold,
                              color: tx.isIncome ? Colors.green : Colors.red,
                              fontSize: 14
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}