import 'package:flutter/material.dart';

class BookingView extends StatelessWidget {
  const BookingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Booking')),
      body: const Center(
        child: Text(
          'Halaman Kosong Booking',
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),
      ),
    );
  }
}