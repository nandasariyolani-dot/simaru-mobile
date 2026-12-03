import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'booking_page.dart';
import 'profile_page.dart';

class MainNavigationPage extends StatelessWidget {
  const MainNavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: TabBarView(
          children: [
            DashboardPage(),
            BookingPage(),
            ProfilePage(),
          ],
        ),
        bottomNavigationBar: Container(
          color: Colors.white,
          child: const TabBar(
            labelColor: Colors.green,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.green,
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.book_online), text: 'Booking'),
              Tab(icon: Icon(Icons.person), text: 'Account'),
            ],
          ),
        ),
      ),
    );
  }
}