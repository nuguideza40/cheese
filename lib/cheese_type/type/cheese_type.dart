
import 'package:flutter/material.dart';
import 'package:cheese/cheese_type/type/cheese_type.dart';

// ------------------------------------
// ส่วนที่ 1: Data Model (การจัดประเภทชีส)
// ------------------------------------

enum CheeseType {
  fresh,      // ชีสสด (เช่น Mozzarella, Feta)
  soft,       // ชีสนุ่ม (เช่น Brie, Camembert)
  semiHard,   // ชีสกึ่งแข็ง (เช่น Cheddar, Gouda)
  hard,       // ชีสแข็ง (เช่น Parmesan, Gruyère)
  blue;       // บลูชีส (เช่น Roquefort, Gorgonzola)

  String get displayName {
    switch (this) {
      case CheeseType.fresh: return 'ชีสสด (Fresh)';
      case CheeseType.soft: return 'ชีสนุ่ม (Soft)';
      case CheeseType.semiHard: return 'ชีสกึ่งแข็ง (Semi-Hard)';
      case CheeseType.hard: return 'ชีสแข็ง (Hard)';
      case CheeseType.blue: return 'บลูชีส (Blue)';
    }
  }
}

class Cheese {
  final String name; 
  final CheeseType type; 
  final String description; 

  const Cheese({
    required this.name,
    required this.type,
    required this.description,
  });
}

// ข้อมูลชีสจำลอง
final List<Cheese> allCheeses = [
  const Cheese(name: 'Mozzarella', type: CheeseType.fresh, description: 'ชีสยืด เหมาะสำหรับพิซซ่า'),
  const Cheese(name: 'Feta', type: CheeseType.fresh, description: 'ชีสเค็ม, ร่วนซุย, ใช้ในสลัด'),
  const Cheese(name: 'Brie', type: CheeseType.soft, description: 'มีเปลือกขาวนุ่ม เนื้อในครีมมี่'),
  const Cheese(name: 'Camembert', type: CheeseType.soft, description: 'คล้าย Brie แต่รสชาติเข้มข้นกว่า'),
  const Cheese(name: 'Cheddar', type: CheeseType.semiHard, description: 'รสอ่อนถึงเข้มข้น, ใช้ทำเบอร์เกอร์'),
  const Cheese(name: 'Gouda', type: CheeseType.semiHard, description: 'รสหวานเล็กน้อย, เนเธอร์แลนด์'),
  const Cheese(name: 'Parmesan', type: CheeseType.hard, description: 'เนื้อแข็งมาก, ขูดโรยพาสต้า'),
  const Cheese(name: 'Gruyère', type: CheeseType.hard, description: 'รสถั่ว, ใช้ทำ Fondue และ French Onion Soup'),
  const Cheese(name: 'Roquefort', type: CheeseType.blue, description: 'บลูชีสฝรั่งเศสจากนมแกะ, รสเผ็ดร้อน'),
];