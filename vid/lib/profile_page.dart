import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  // PERBAIKAN: Menggunakan super.key
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil Saya")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(width: double.infinity),

            // Foto/Avatar
            const CircleAvatar(
              radius: 60,
              // Pastikan Anda punya file 'avatar_profil.png' di folder 'assets/images'
              backgroundImage: AssetImage('assets/images/avatar_profil.png'),
              backgroundColor: Colors.deepPurpleAccent,
            ),
            const SizedBox(height: 20),

            // Data Teks
            Text(
              "Indra Agustyawan",
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              "ID Pengguna: 23670003",
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: Colors.white70),
            ),
            Text(
              "indraagustyawan@gmail.com",
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(color: Colors.white70),
            ),
            const SizedBox(height: 24),
            const Divider(color: Colors.white24),
            const SizedBox(height: 24),

            // Row Info Tambahan
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildInfoColumn("Prodi", "Teknik Informatika"),
                _buildInfoColumn("Semester", "5"),
              ],
            ),

            const Spacer(), // Mendorong tombol ke bawah
            // Tombol Kembali
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.grey[800], // Warna beda untuk 'kembali'
              ),
              child: const Text("KEMBALI KE DASHBOARD"),
              onPressed: () {
                // Navigasi kembali
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk info di Row
  Widget _buildInfoColumn(String title, String value) {
    return Column(
      children: [
        Text(title, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
