import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      home: const MenuPage(),
    );
  }
}

// ================= หน้าเมนู =================
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const Calculate1Page()),
            ),
            icon: const Icon(Icons.swap_horiz),
            label: const Text(
              'กิโลเมตรเป็นไมล์',
              style: TextStyle(fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}

// ================= หน้าคำนวณ 1 =================
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});

  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  // 1 ไมล์ = 1.609 กิโลเมตร
  static const double kmPerMile = 1.609;

  final TextEditingController _kmController = TextEditingController();
  double? _miles;

  @override
  void dispose() {
    _kmController.dispose();
    super.dispose();
  }

  void _calculate() {
    final km = double.tryParse(_kmController.text.trim());
    setState(() {
      _miles = km == null ? null : km / kmPerMile;
    });
  }

  void _clear() {
    _kmController.clear();
    setState(() => _miles = null);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('แปลงกิโลเมตรเป็นไมล์'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // การ์ดแสดงผลลัพธ์
            Card(
              elevation: 4,
              color: colorScheme.primaryContainer,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(Icons.route, size: 48, color: colorScheme.primary),
                    const SizedBox(height: 12),
                    Text(
                      _miles == null
                          ? 'กรอกค่าเพื่อคำนวณ'
                          : '${_kmController.text} กิโลเมตร',
                      style: TextStyle(
                        fontSize: 16,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _miles == null
                          ? '-'
                          : '${_miles!.toStringAsFixed(4)} ไมล์',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // ช่องกรอกกิโลเมตร
            TextField(
              controller: _kmController,
              keyboardType:
              const TextInputType.numberWithOptions(decimal: true),
              onSubmitted: (_) => _calculate(),
              decoration: const InputDecoration(
                labelText: 'กิโลเมตร (km)',
                prefixIcon: Icon(Icons.looks_one),
              ),
            ),
            const SizedBox(height: 16),

            // ปุ่มคำนวณและล้างค่า
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _clear,
                    icon: const Icon(Icons.refresh),
                    label: const Text('ล้าง'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    onPressed: _calculate,
                    icon: const Icon(Icons.calculate),
                    label: const Text('คำนวณ'),
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}