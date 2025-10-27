import 'package:cheese/cheese_type/type/cheese_type.dart';
import 'package:flutter/material.dart';

class CheeseListScreen extends StatelessWidget {
  final CheeseType type;

  const CheeseListScreen({super.key, required this.type});

  

  @override
  Widget build(BuildContext context) {
    // กรองเอาเฉพาะชีสที่ตรงกับประเภทที่เลือก
    final filteredCheeses = allCheeses
        .where((cheese) => cheese.type == type)
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('${type.displayName}'),
        backgroundColor: Colors.lightGreen.shade100,
      ),
      body: filteredCheeses.isEmpty
          ? const Center(child: Text('ไม่มีข้อมูลชีสในประเภทนี้'))
          : ListView.builder(
              itemCount: filteredCheeses.length,
              itemBuilder: (context, index) {
                final cheese = filteredCheeses[index];
                return ListTile(
                  title: Text(cheese.name),
                  subtitle: Text(cheese.description),
                  leading: const Icon(Icons.info_outline, color: Colors.blue),
                );
              },
            ),
    );
  }
}