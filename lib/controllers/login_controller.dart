import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:get_storage/get_storage.dart';

class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final tempStorage = GetStorage();
  var isLoading = false.obs;

  void login() async {
    // 1. Validasi Input
    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
      Get.snackbar(
        "Error",
        "Email dan password tidak boleh kosong!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      isLoading.value = true;

      final response = await http.post(
        Uri.parse('http://127.0.0.1:8000/api/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'email': emailController.text,
          'password': passwordController.text,
        }),
      );

      final responseBody = jsonDecode(response.body);

      if (response.statusCode == 200) {
        // Ambil data user dengan aman menggunakan operator null-aware (?.)
        final userData = responseBody['user'] ?? responseBody['data'];
        final String name = userData?['name'] ?? responseBody['name'] ?? 'User';
        final String email = userData?['email'] ?? emailController.text;
        final String token = responseBody['access_token'] ?? responseBody['token'] ?? '';

        // Simpan ke storage
        tempStorage.write('username', name);
        tempStorage.write('email', email);
        tempStorage.write('token', token);

        Get.snackbar(
          "Berhasil",
          "Selamat datang, $name!",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        Get.offAllNamed('/dashboard');
      } else {
        String errorMessage = responseBody['message'] ?? 'Gagal login, periksa email dan password.';
        
        Get.snackbar(
          "Error",
          errorMessage,
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Koneksi gagal: $e",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      // Memastikan loading berhenti baik sukses maupun gagal
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}