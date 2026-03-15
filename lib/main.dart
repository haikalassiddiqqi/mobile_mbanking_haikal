import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "simulasi m-BCA",
      home: const BerandaBank(),
    );
  }
}

class BerandaBank extends StatelessWidget {
  const BerandaBank({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar bagian atas
      appBar: AppBar(
        title: const Text("m-BCA", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: const Color(0xFF004A99), // Warna biru khas BCA
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications, color: Colors.white)),
        ],
      ),
      body: Column(
        children: [
          // Bagian Header/Banner Nama
          Container(
            padding: const EdgeInsets.all(16),
            width: double.infinity,
            color: Colors.blue[100],
            child: const Text(
              "Selamat Datang, di Aplikasi m-BCA",
              style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004A99)),
            ),
          ),

          // Grid Menu (Aplikasi m-BCA style)
          Expanded(
            child: GridView.count(
              crossAxisCount: 3, // 3 kolom ke samping
              padding: const EdgeInsets.all(20),
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              children: [
                _buildMenu(Icons.account_balance_wallet, "m-Info"),
                _buildMenu(Icons.swap_horiz, "m-Transfer"),
                _buildMenu(Icons.shopping_cart, "m-Payment"),
                _buildMenu(Icons.receipt_long, "m-Commerce"),
                _buildMenu(Icons.no_encryption_gmailerrorred, "Cardless"),
                _buildMenu(Icons.admin_panel_settings, "Admin"),
              ],
            ),
          ),
          
          // Bagian Bawah (Footer/Promosi)
          Container(
            margin: const EdgeInsets.all(16),
            height: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              image: const DecorationImage(
                image: NetworkImage('https://placehold.co/600x400/004A99/white?text=Promo+Bank+Hari+Ini'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Fungsi bantuan (helper) untuk membuat tombol menu
  Widget _buildMenu(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xFF004A99),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: Colors.white, size: 32),
        ),
        const SizedBox(height: 10),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}