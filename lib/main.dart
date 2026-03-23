import 'package:flutter/material.dart';

void main() {
  runApp(const SeabankApp());
}

class SeabankApp extends StatelessWidget {
  const SeabankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Seabank',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mendapatkan ukuran layar
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Diva Rosa Yunita',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            Text(
              'No Rekening: 95935019673',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: () {}),
        ],
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Card Saldo
            Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Saldo', style: TextStyle(color: Colors.white)),
                  SizedBox(height: 5),
                  Text(
                    'Rp 30.228',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),

                  // TABUNGAN & DEPOSITO SEJAJAR
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // TABUNGAN
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Tabungan',
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            'Rp 30.228',
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(
                            '2.5% p.a. cair harian',
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ],
                      ),

                      // DEPOSITO
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Deposito',
                            style: TextStyle(color: Colors.white),
                          ),
                          Text('Rp 0', style: TextStyle(color: Colors.white)),
                          SizedBox(height: 5),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.yellow,
                            ),
                            onPressed: () {},
                            child: const Text(
                              'Buka Deposito',
                              style: TextStyle(color: Colors.brown),
                            ),
                          ),
                          Text(
                            'Hingga 6% p.a.',
                            style: TextStyle(color: Colors.white, fontSize: 10),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Grid Menu
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  menuItem(Icons.transfer_within_a_station, 'Transfer'),
                  menuItem(Icons.money, 'Top Up & Tagihan', isPromo: true),
                  menuItem(Icons.account_balance_wallet, 'Top Up E-Wallet'),
                  menuItem(Icons.person_add, 'Undang Teman'),
                  menuItem(Icons.savings, 'Deposito', isGratis: true),
                  menuItem(Icons.send, 'Tarik Tunai', isGratis: true),
                  menuItem(Icons.pie_chart, 'Pinjaman'),
                  menuItem(Icons.more_horiz, 'Lihat Semua'),
                ],
              ),
            ),
            // Informasi Penting
            Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(10),
              color: Colors.yellow.shade100,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Penting',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  const Text('Nasabah yang terhormat, ...'),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Lihat selengkapnya'),
                  ),
                ],
              ),
            ),
            // Banner Promosi
            Container(
              height: 150,
              margin: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  'Banner Promosi',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
            // Countdown Timer
            Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.orange.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Text('Dimulai dalam'),
                      Text(
                        '02:08:42',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text('JAM MNT DTK'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.orange,

        showSelectedLabels: true,
        showUnselectedLabels: true,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(
            icon: Icon(Icons.send),
            label: 'Bayar/Transfer',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.qr_code), label: 'QRIS'),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_balance_wallet),
            label: 'Deposito',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Saya'),
        ],
      ),
    );
  }

  // Widget menuItem harus tetap non-const jika mengandung logika
  static Widget menuItem(
    IconData icon,
    String label, {
    bool isPromo = false,
    bool isGratis = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundColor: Colors.orange,
              child: Icon(icon, color: Colors.white),
            ),
            if (isPromo || isGratis)
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    isPromo ? 'Promo' : 'Gratis',
                    style: const TextStyle(color: Colors.white, fontSize: 8),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
