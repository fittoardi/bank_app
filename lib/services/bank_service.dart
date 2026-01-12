import 'dart:convert';
import 'package:http/http.dart' as http;
import '../data_dummy.dart';

class BankService {
  // Ganti URL sesuai device:
  // Android Emulator: "http://10.0.2.2:3000/api"
  // iOS / Web: "http://localhost:3000/api"
  final String baseUrl = "http://10.0.2.2:3000/api";

  // Header wajib untuk menembus Middleware
  final Map<String, String> headers = {
    'Content-Type': 'application/json',
    'x-api-key': 'rahasia-bank-123', // Kunci harus sama dengan server.js
  };

  // 1. Fungsi Transfer Beda Bank (Real API)
  Future<Map<String, dynamic>> transferBedaBank(
    String bankName,
    String rek,
    int amount,
    int adminFee,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/transfer-bank'),
        headers: headers,
        body: jsonEncode({
          "bankName": bankName,
          "rek": rek,
          "amount": amount,
          "adminFee": adminFee,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == true) {
        // Update Data Lokal agar UI berubah
        BankData.currentBalance = data['data']['current_balance'];

        // Menambah riwayat manual ke UI (agar tidak perlu fetch ulang seluruh list)
        BankData.addTransaction(
          "Transfer ke $bankName",
          amount + adminFee,
          false,
        );

        return {"status": true, "message": data['message']};
      } else {
        return {
          "status": false,
          "message": data['message'] ?? "Terjadi kesalahan server",
        };
      }
    } catch (e) {
      return {"status": false, "message": "Gagal koneksi ke server: $e"};
    }
  }

  // 2. Fungsi Ambil Data Dashboard (Saldo & History) - Opsional jika mau dipakai di Home
  Future<void> fetchDashboardData() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/dashboard'),
        headers:
            headers, // Tetap kirim header meski GET (opsional tergantung server)
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == true) {
          BankData.currentBalance = data['data']['balance'];
          // Di sini Anda bisa mapping ulang data['data']['transactions'] ke List<Transaction>
        }
      }
    } catch (e) {
      print("Error fetching data: $e");
    }
  }
}
