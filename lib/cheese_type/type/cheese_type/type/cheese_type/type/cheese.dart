import 'package:cheese/home/cheeselist.dart';
import 'package:flutter/material.dart';
import 'package:cheese/cheese_type/type/cheese_type.dart';


class CheeseType extends StatelessWidget {
  static var displayName;

  const CheeseType({super.key});
  
  static get values => null;

  @override
  Widget build(BuildContext context) {
    // ดึงประเภทชีสที่ไม่ซ้ำกันทั้งหมดจากรายการ
    final uniqueTypes = CheeseType.values;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ประเภทของชีสตามเนื้อสัมผัส'),
        backgroundColor: Colors.yellow.shade100,
      ),
      body: ListView.builder(
        itemCount: uniqueTypes.length,
        itemBuilder: (context, index) {
          final type = uniqueTypes[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              leading: const Icon(Icons.category, color: Colors.brown),
              title: Text(
                CheeseType.displayName as String,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                // ไปยังหน้า 3: ชีสแต่ละประเภทมีอะไรบ้าง
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CheeseListScreen(type: type),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}