// lib/main.dart

import 'package:flutter/material.dart';
// import file DetailScreen Anda
import 'package:biodata_app2/detail_screen.dart'; // Ganti 'biodata_app2' jika nama proyek Anda berbeda
// ... import lainnya

// Import library ikon khusus (untuk logo sosial media)
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

// MyApp tetap StatelessWidget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Modern Profile App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(
            255,
            60,
            140,
            200,
          ), // Warna utama AppBar
          iconTheme: IconThemeData(color: Colors.white),
        ),
        scaffoldBackgroundColor: const Color.fromARGB(
          255,
          238,
          242,
          245,
        ), // Warna latar belakang yang lembut
      ),
      home: const ModernProfileScreen(), // Menggunakan widget utama baru
    );
  }
}

// Widget utama menggunakan CustomScrollView & SliverAppBar
class ModernProfileScreen extends StatelessWidget {
  const ModernProfileScreen({super.key});

  // Data Biodata
  final String nama = "M. farhan c";
  final String nim = "701230079";
  final String hobi = "sepakbola, Olahraga, dan Coding";
  final List<String> keahlian = const [
    "Flutter",
    "Dart",
    "UI/UX Dasar",
    "sepakbola",
  ];

  // Widget kustom untuk membuat chip keahlian
  Widget _buildSkillChip(String skill) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: Chip(
        label: Text(
          skill,
          style: const TextStyle(color: Colors.white, fontSize: 13),
        ),
        backgroundColor: const Color.fromARGB(
          255,
          80,
          180,
          255,
        ), // Warna chip biru muda
        elevation: 2,
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      ),
    );
  }

  // Widget untuk item informasi detail
  Widget _buildInfoItem(IconData icon, String title, String subtitle) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color.fromARGB(255, 60, 140, 200),
          size: 30,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(subtitle, style: const TextStyle(fontSize: 14)),
      ),
    );
  }

  // Widget baru untuk menampilkan ikon sosial media di footer
  Widget _buildSocialIconRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Ikon Email
          IconButton(
            icon: const Icon(
              Icons.email,
              color: Color.fromARGB(255, 60, 140, 200),
              size: 30,
            ),
            onPressed: () {},
          ),
          // Ikon Instagram
          IconButton(
            icon: const FaIcon(
              FontAwesomeIcons.instagram,
              color: Color.fromARGB(255, 225, 48, 108),
              size: 30,
            ),
            onPressed: () {},
          ),
          // Ikon WhatsApp
          IconButton(
            icon: const FaIcon(
              FontAwesomeIcons.whatsapp,
              color: Colors.green,
              size: 30,
            ),
            onPressed: () {},
          ),
          // Ikon GitHub (Contoh tambahan)
          IconButton(
            icon: const FaIcon(
              FontAwesomeIcons.github,
              color: Colors.black,
              size: 30,
            ),
            onPressed: () {},
          ),
        ],
      ),
    );
  }

  // --- Bagian Konten Utama ---
  Widget _buildMainContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. INFO UTAMA (Nama, NIM)
          const Text(
            "Informasi Dasar",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 50, 50, 50),
            ),
          ),
          const Divider(thickness: 1, color: Colors.black12),
          _buildInfoItem(Icons.person, "Nama", nama),
          _buildInfoItem(Icons.badge, "NIM", nim),
          _buildInfoItem(Icons.favorite, "Hobi", hobi),

          const SizedBox(height: 20),

          // 2. KEAHLIAN/SKILL
          const Text(
            "Keahlian & Minat",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 50, 50, 50),
            ),
          ),
          const Divider(thickness: 1, color: Colors.black12),
          Wrap(
            spacing: 8.0, // Jarak antar chip secara horizontal
            runSpacing: 4.0, // Jarak antar baris chip
            children: keahlian.map((skill) => _buildSkillChip(skill)).toList(),
          ),

          const SizedBox(height: 20),

          // 3. BIOGRAFI SINGKAT
          const Text(
            "Biografi Singkat",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 50, 50, 50),
            ),
          ),
          const Divider(thickness: 1, color: Colors.black12),
          const Card(
            elevation: 2,
            child: Padding(
              padding: EdgeInsets.all(15.0),
              child: Text(
                "Memilih teknologi adalah langkah cerdas. Ini adalah titik temu di mana logika Anda menjadi fondasi, dan kreativitas menjadi motor penggerak. Dengan bekal akademik yang kuat dan minat pada pemrograman, saya fokus pada pengembangan aplikasi modern menggunakan Flutter. Olahraga seperti badminton dan aktivitas fisik menjadi penyeimbang untuk menjaga konsentrasi.",
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Color.fromARGB(255, 70, 70, 70),
                ),
                textAlign: TextAlign.justify,
              ),
            ),
          ),

          // ... di dalam _buildMainContent(BuildContext context)
          const SizedBox(height: 30),

          // 🌟🌟 TAMBAHKAN KODE INI 🌟🌟
          Center(
            // Gunakan Center agar tombol berada di tengah konten
            child: ElevatedButton(
              onPressed: () {
                // Perintah untuk berpindah ke halaman DetailScreen
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const DetailScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 60, 140, 200),
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Lihat Detail Lainnya →',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 30), // Pastikan ini tetap ada di bagian akhir
          // ...
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          // 1. SliverAppBar (Header yang dapat diciutkan)
          SliverAppBar(
            expandedHeight: 250.0, // Tinggi saat diperluas
            floating: false,
            pinned: true, // AppBar tetap di atas saat digulir
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: true,
              title: const Text(
                "Profil Mahasiswa",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  shadows: [Shadow(blurRadius: 3, color: Colors.black54)],
                ),
              ),
              background: Container(
                color: const Color.fromARGB(
                  255,
                  60,
                  140,
                  200,
                ), // Background header
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    // Foto Profile
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        image: const DecorationImage(
                          image: AssetImage('assets/farhan.jpg'),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: const [
                          BoxShadow(color: Colors.black54, blurRadius: 10),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "M.farhan c - Sistem Informasi",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        shadows: [Shadow(blurRadius: 2, color: Colors.black54)],
                      ),
                    ),
                    // Baris Ikon Sosial Media
                    _buildSocialIconRow(),
                  ],
                ),
              ),
            ),
          ),

          // 2. SliverList (Konten Utama)
          SliverList(
            delegate: SliverChildListDelegate([
              _buildMainContent(context),
              // Padding di bawah untuk margin
              const SizedBox(height: 20),
            ]),
          ),
        ],
      ),
    );
  }
}
