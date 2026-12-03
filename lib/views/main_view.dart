import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/main_controller.dart';
// Ambil Dashboard dari folder pages yang sudah ada
import '../pages/dashboard_page.dart'; 
// Ambil Booking dari folder views
import 'booking_view.dart'; 
// Buat ProfileView langsung di sini atau buat file terpisah
import 'profile_view.dart'; 

class MainView extends StatelessWidget {
  MainView({super.key});

  final MainController controller = Get.put(MainController());

  // Daftar halaman untuk Bottom Navbar
  final List<Widget> pages = [
    const DashboardPage(), // Menggunakan Dashboard yang sudah ada di folder pages
    const BookingView(),   // Halaman kosong booking
    ProfileView(),         // Halaman profil user
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() => pages[controller.currentIndex.value]),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changePage,
          selectedItemColor: Colors.blue,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.book_online),
              label: 'Booking',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}