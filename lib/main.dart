import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controller/counter_controller.dart';
import 'controller/counter_manual_controller.dart';
import 'counter_buttons.dart';
import 'counter_display.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // GetMaterialApp agar snackbar dan dialog bisa tanpa context
    return GetMaterialApp(
      title: 'Aplikasi Counter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

/// Halaman awal untuk memilih versi
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Praktikum Counter')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Get.to(() => const CounterObxPage()),
              child: const Text('Versi Obx (Reactive)'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Get.to(() => const CounterBuilderPage()),
              child: const Text('Versi GetBuilder (Manual)'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Versi 1: Obx, UI update otomatis
class CounterObxPage extends StatelessWidget {
  const CounterObxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CounterController());

    return Scaffold(
      appBar: AppBar(title: const Text('Counter - Obx')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() => CounterDisplay(value: controller.count.value)),
            const SizedBox(height: 32),
            CounterButtons(
              onAdd: controller.increment,
              onSubtract: controller.decrement,
              onReset: controller.reset,
            ),
          ],
        ),
      ),
    );
  }
}

/// Versi 2: GetBuilder, UI update hanya saat update() dipanggil
class CounterBuilderPage extends StatelessWidget {
  const CounterBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CounterBuilderController());

    return Scaffold(
      appBar: AppBar(title: const Text('Counter - GetBuilder')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GetBuilder<CounterBuilderController>(
              builder: (c) => CounterDisplay(value: c.count),
            ),
            const SizedBox(height: 32),
            CounterButtons(
              onAdd: controller.increment,
              onSubtract: controller.decrement,
              onReset: controller.reset,
            ),
          ],
        ),
      ),
    );
  }
}