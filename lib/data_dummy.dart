import 'models/transaction_model.dart';

class BankData {
  static int currentBalance = 24500000;

  static List<Transaction> transactions = [
    Transaction(title: "Gaji Bulanan", date: "01 Jan 2026", amount: "15000000", isIncome: true),
    Transaction(title: "Bayar Listrik", date: "15 Jan 2026", amount: "150000", isIncome: false),
  ];

  // --- TAMBAHAN BARU: DAFTAR BANK ---
  static List<String> listBank = [
    "Bank BCA",
    "Bank Mandiri",
    "Bank BRI",
    "Bank BNI",
    "Bank Syariah Indonesia (BSI)",
    "CIMB Niaga"
  ];

  static List<Map<String, String>>? get layananBayar => null;

  static get eWallets => null;

  static void addTransaction(String title, int amount, bool isIncome) {
    if (isIncome) {
      currentBalance += amount;
    } else {
      currentBalance -= amount;
    }
    
    transactions.insert(0, Transaction(
      title: title,
      date: "Baru saja",
      amount: amount.toString(),
      isIncome: isIncome
    ));
  }
}