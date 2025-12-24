import 'package:flutter/material.dart';

class BMIPage extends StatelessWidget {
  final String name, id, age, gender;
  final double weight, height;

  const BMIPage({
    super.key,
    required this.name,
    required this.id,
    required this.age,
    required this.gender,
    required this.weight,
    required this.height,
  });

  // คำนวณ BMI อัตโนมัติ
  double get bmi => weight / ((height / 100) * (height / 100));

  String get _bmiStatus {
    if (bmi < 18.5) return "น้ำหนักน้อย / ผอม";
    if (bmi < 23.0) return "ปกติ / สุขภาพดี";
    if (bmi < 25.0) return "ท้วม / โรคอ้วนระดับ 1";
    if (bmi < 30.0) return "อ้วน / โรคอ้วนระดับ 2";
    return "อ้วนมาก / โรคอ้วนระดับ 3";
  }

  Color get _statusColor {
    if (bmi < 18.5) return Colors.orangeAccent;
    if (bmi < 23.0) return const Color(0xFF10B981);
    if (bmi < 25.0) return Colors.yellowAccent;
    return Colors.redAccent;
  }

  String get _healthAdvice {
    if (bmi < 18.5) return "💡 ควรทานอาหารที่มีโปรตีนและพลังงานสูงขึ้น";
    if (bmi < 23.0) return "💡 สุขภาพดีเยี่ยม! รักษามาตรฐานนี้ไว้";
    if (bmi < 25.0) return "💡 เริ่มมีน้ำหนักเกิน เลี่ยงของหวานและออกกำลังกายสม่ำเสมอ";
    if (bmi < 30.0) return "💡 เสี่ยงต่อโรคความดัน ควรลดแป้งและน้ำตาล";
    return "💡 อันตราย! เสี่ยงต่อโรคเรื้อรัง ควรพบแพทย์เพื่อตรวจสุขภาพ";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(title: const Text("RESULT"), backgroundColor: const Color(0xFF1E293B)),
      body: Center(
        child: Card(
          color: const Color(0xFF1E293B),
          margin: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
                Text("รหัสนิสิต: $id | อายุ: $age", style: const TextStyle(color: Colors.white54)),
                const Divider(height: 40, color: Colors.white10),
                Text(bmi.toStringAsFixed(2), style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold, color: _statusColor)),
                Text(_bmiStatus, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: _statusColor)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(15)),
                  child: Text(_healthAdvice, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 15)),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white10, foregroundColor: Colors.white),
                  child: const Text("กลับ"),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}