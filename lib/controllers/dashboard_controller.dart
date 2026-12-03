import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:simaru/binding/dashboard.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class DashboardController extends GetxController {
  final tempStorage = GetStorage();
  final token = ''.obs;
  final username = ''.obs;
  final email = ''.obs;
  final userId = 0.obs;
  final userCreatedAt = ''.obs;

  final isLoading = false.obs;
  final totalUser = 0.obs;
  final totalRuangan = 0.obs;
  final totalBooking = 0.obs;
  final ruanganTersedia = 0.obs;

  @override
  void onInit() {
    super.onInit();
    token.value = tempStorage.read('token') ?? '';
    username.value = tempStorage.read('username') ?? '';
    email.value = tempStorage.read('email') ?? '';
    dashboard();
    fetchUserProfile();
  }

  void fetchUserProfile() async {
    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/user'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> userData = json.decode(response.body);
        userId.value = userData['id'] ?? 0;
        username.value = userData['name'] ?? username.value;
        email.value = userData['email'] ?? email.value;
        userCreatedAt.value = userData['created_at'] ?? '-';
      } else {
        print('Gagal ambil /api/user: ${response.statusCode}');
      }
    } catch (e) {
      print('Error /api/user: $e');
    }
  }

  void dashboard() async {
    if (isLoading.value) return;
    isLoading.value = true;

    try {
      final response = await http.get(
        Uri.parse('http://127.0.0.1:8000/api/dashboard'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer ${token.value}',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseBody = json.decode(response.body);

        final statsData = responseBody['stats'] ?? responseBody;
        DashboardModel data = DashboardModel.fromJson(statsData);

        totalUser.value = data.totalUser;
        totalRuangan.value = data.totalRuangan;
        totalBooking.value = data.totalBooking;
        ruanganTersedia.value = data.ruanganTersedia;

        print('--- DATA DIPROSES ---');
        print('Total User diset ke: ${totalUser.value}');
      }
    } catch (e) {
      print('Error Exception: $e');
    } finally {
      isLoading.value = false;
    }
  }
}