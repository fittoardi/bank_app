import 'dart:async';
import '../data_dummy.dart';

class BankService {
  // Simulasi API Transfer Beda Bank
  Future<Map<String, dynamic>> transferBedaBank(String bankName, String rek, int amount, int adminFee) async {
    
    // 1. Simulasi Loading Jaringan (2 Detik)
    await Future.delayed(Duration(seconds: 2));

    int totalPotongan = amount + adminFee;

    // 2. Cek Saldo
    if (totalPotongan > BankData.currentBalance) {
      return {
        "status": false,
        "message": "Saldo tidak mencukupi untuk transaksi + biaya admin."
      };
    }

    // 3. Sukses -> Update Data Lokal
    BankData.addTransaction("Transfer ke $bankName", totalPotongan, false);

    return {
      "status": true,
      "message": "Transfer Berhasil ke $bankName ($rek)"
    };
  }
}