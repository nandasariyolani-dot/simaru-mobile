import 'package:flutter/material.dart';

class ProfileView extends StatelessWidget {
  ProfileView({super.key});

  // Contoh data (bisa dianggap sebagai data dari State/Slice User)
  final Map<String, String> userData = {
    'name': 'Ahmad Simaru',
    'email': 'ahmad.simaru@student.ac.id',
    'phone': '+62 812-3456-7890',
    'role': 'Mahasiswa / Regular User',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Pengguna')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Bagian Atas: Kalimat sapaan & Avatar
            const CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blueAccent,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 12),
            const Text(
              'Halo, Selamat Datang!',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            Text(
              userData['name']!,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // Bagian Bawah: Tampilkan data slice user berbentuk Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.email, color: Colors.blue),
                      title: const Text('Email'),
                      subtitle: Text(userData['email']!),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.phone, color: Colors.green),
                      title: const Text('Telepon'),
                      subtitle: Text(userData['phone']!),
                    ),
                    const Divider(),
                    ListTile(
                      leading: const Icon(Icons.badge, color: Colors.orange),
                      title: const Text('Status Akun'),
                      subtitle: Text(userData['role']!),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}