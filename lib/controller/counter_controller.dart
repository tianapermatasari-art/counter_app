import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'counter_feedback.dart';

/// Versi REAKTIF: dipakai bersama widget Obx.
class CounterController extends GetxController {
  // .obs membuat nilai menjadi reactive (RxInt).
  // Setiap nilainya berubah, Obx yang membacanya otomatis rebuild.
  final count = 0.obs;

  // Pengganti initState() dan dispose() pada Praktikum 7.
  @override
  void onInit() {
    super.onInit();
    debugPrint('Counter dimulai');
  }

  @override
  void onClose() {
    debugPrint('Counter ditutup');
    super.onClose();
  }

  void increment() {
    count.value++;
    CounterFeedback.showMilestone(count.value);
  }

  void decrement() {
    // Angka tidak boleh minus
    if (count.value > 0) {
      count.value--;
    }
  }

  void reset() {
    CounterFeedback.confirmReset(onConfirm: () => count.value = 0);
  }
}