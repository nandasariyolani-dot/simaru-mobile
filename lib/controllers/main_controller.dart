import 'package:get/get.dart';

class MainController extends GetxController {
  // Indeks aktif untuk Bottom Navigation Bar
  var currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
  }
}