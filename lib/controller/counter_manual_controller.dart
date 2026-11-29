import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../utils/counter_feedback.dart';

/// Versi MANUAL: dipakai bersama widget GetBuilder.
///
/// Perbedaan dengan CounterController (Obx):
/// - count adalah int biasa, tanpa .obs.
/// - UI TIDAK berubah otomatis. update() harus dipanggil sendiri;
///   kalau lupa, nilai di controller berubah tetapi layar tetap lama.
/// - update() me-rebuild GetBuilder milik controller ini, sedangkan
///   Obx rebuild saat nilai .obs yang dibacanya berubah.
/// - GetBuilder lebih ringan karena tidak memakai stream.
class CounterBuilderController extends GetxController {
  int count = 0;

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
    count++;
    update(); // beri tahu GetBuilder untuk rebuild
    CounterFeedback.showMilestone(count);
  }

  void decrement() {
    // Angka tidak boleh minus
    if (count > 0) {
      count--;
      update();
    }
  }

  void reset() {
    CounterFeedback.confirmReset(
      onConfirm: () {
        count = 0;
        update();
      },
    );
  }
}