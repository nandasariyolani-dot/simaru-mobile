import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/dashboard_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.put(DashboardController());

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Account', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => Row(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.green.shade100,
                  child: Icon(Icons.person, size: 42, color: Colors.green.shade700),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        controller.username.value,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        controller.email.value,
                        style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'ID User: #${controller.userId.value}',
                        style: TextStyle(fontSize: 12, color: Colors.green.shade700),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.chevron_right, color: Colors.grey),
              ],
            )),
            const SizedBox(height: 28),
            const Text(
              'Statistik Ruangan & Booking',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Obx(() => Column(
              children: [
                _buildMenuTile('Total User', '${controller.totalUser.value} User'),
                _buildMenuTile('Total Ruangan', '${controller.totalRuangan.value} Ruangan'),
                _buildMenuTile('Total Booking', '${controller.totalBooking.value} Booking'),
                _buildMenuTile('Ruangan Tersedia', '${controller.ruanganTersedia.value} Tersedia'),
              ],
            )),
            const SizedBox(height: 24),
            const Text(
              'My account',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Obx(() => Column(
              children: [
                _buildMenuTile('Email Terdaftar', controller.email.value),
                _buildMenuTile('Bergabung Sejak', controller.userCreatedAt.value.split('T').first),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Logout',
                    style: TextStyle(color: Colors.red, fontWeight: FontWeight.w600),
                  ),
                  trailing: const Icon(Icons.logout, color: Colors.red, size: 20),
                  onTap: () => Get.offAllNamed('/login'),
                ),
              ],
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuTile(String title, String trailingText) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(title, style: const TextStyle(fontSize: 15)),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                trailingText,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}