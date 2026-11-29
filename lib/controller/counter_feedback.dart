import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// SnackBar dan dialog yang dipakai bersama oleh kedua controller.
/// Semuanya dipanggil tanpa BuildContext.
class CounterFeedback {
  static void showMilestone(int value) {
    // Hanya untuk kelipatan 10 positif: 10, 20, 30, ...
    if (value <= 0 || value % 10 != 0) return;

    Get.snackbar(
      'Selamat! 🎉',
      'Counter sudah mencapai $value',
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.shade600,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      duration: const Duration(seconds: 3),
    );
  }

  static void confirmReset({required VoidCallback onConfirm}) {
    Get.defaultDialog(
      title: 'Konfirmasi',
      middleText: 'Yakin reset?',
      // navigator?.pop() dipakai untuk menutup dialog. Pada GetX 4,
      // Get.back() bisa menutup snackbar lebih dulu jika masih tampil,
      // sehingga dialognya tidak ikut tertutup.
      cancel: OutlinedButton(
        onPressed: () => navigator?.pop(),
        child: const Text('Batal'),
      ),
      confirm: FilledButton(
        onPressed: () {
          onConfirm();
          navigator?.pop();
        },
        child: const Text('Ya, reset'),
      ),
    );
  }
}