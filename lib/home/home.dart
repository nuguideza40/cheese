import 'package:flutter/material.dart';
import 'package:cheese/cheese_type/type/cheese_type.dart';
 


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🧀 คู่มือการแบ่งประเภทชีส'),
        backgroundColor: Colors.orange.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'ยินดีต้อนรับสู่โลกของชีส!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                // ไปยังหน้า 2: ประเภทชีส
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const CheeseTypeScreen()),
                );
              },
              icon: const Icon(Icons.list),
              label: const Text(
                'ดูประเภทชีสทั้งหมด',
                style: TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CheeseTypeScreen extends StatelessWidget {
  const CheeseTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ประเภทชีส'),
        backgroundColor: Colors.orange.shade100,
      ),
      body: const Center(
        child: Text(
          'รายการประเภทชีสจะอยู่ที่นี่',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}