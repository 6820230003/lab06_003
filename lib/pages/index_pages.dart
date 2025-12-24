import 'package:flutter/material.dart';
import 'package:lab06_003/pages/bmi.pages.dart';
import 'bmi_pages.dart'; 

class IndexPages extends StatefulWidget {
  const IndexPages({super.key});

  @override
  State<IndexPages> createState() => _IndexPagesState();
}

class _IndexPagesState extends State<IndexPages> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _idController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();

  final Color bgDark = const Color(0xFF0F172A);      
  final Color cardDark = const Color(0xFF1E293B);    
  final Color primaryCyan = const Color(0xFF22D3EE);   
  final Color accentGreen = const Color(0xFF10B981);  

  String? _selectedGender;

  void _clearData() {
    setState(() {
      _nameController.clear(); _idController.clear(); _ageController.clear();
      _weightController.clear(); _heightController.clear();
      _selectedGender = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgDark,
      appBar: AppBar(
        title: const Text("BMI CALCULATOR", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: cardDark,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 30),
        child: Column(
          children: [
            _buildLabel("ชื่อ - นามสกุล"),
            _buildTextField(_nameController, cardDark, isNumber: false),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(child: Column(children: [_buildLabel("รหัสนิสิต"), _buildTextField(_idController, cardDark)])),
                const SizedBox(width: 15),
                Expanded(child: Column(children: [_buildLabel("อายุ"), _buildTextField(_ageController, cardDark)])),
              ],
            ),
            const SizedBox(height: 15),
            _buildLabel("ระบุเพศ"),
            Row(
              children: [
                Expanded(child: _buildChoiceChip("ชาย")),
                const SizedBox(width: 15),
                Expanded(child: _buildChoiceChip("หญิง")),
              ],
            ),
            const SizedBox(height: 15),
            _buildLabel("ระบุข้อมูลร่างกาย"),
            Row(
              children: [
                Expanded(child: _buildTextField(_weightController, cardDark, hint: "Weight (kg)")),
                const SizedBox(width: 15),
                Expanded(child: _buildTextField(_heightController, cardDark, hint: "Height (cm)")),
              ],
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: _buildActionButton("ยืนยัน", accentGreen, () {
                    if (_weightController.text.isNotEmpty && _heightController.text.isNotEmpty && _selectedGender != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BMIPage(
                            name: _nameController.text,
                            id: _idController.text,
                            age: _ageController.text,
                            gender: _selectedGender!,
                            weight: double.parse(_weightController.text),
                            height: double.parse(_heightController.text),
                          ),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("กรุณากรอกข้อมูลให้ครบถ้วน")));
                    }
                  }),
                ),
                const SizedBox(width: 15),
                Expanded(child: _buildActionButton("ล้างข้อมูล", const Color(0xFFEF4444), _clearData)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) => Padding(padding: const EdgeInsets.only(bottom: 8), child: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white70)));
  Widget _buildTextField(TextEditingController controller, Color color, {String? hint, bool isNumber = true}) => TextField(controller: controller, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white), keyboardType: isNumber ? TextInputType.number : TextInputType.text, decoration: InputDecoration(hintText: hint, hintStyle: const TextStyle(color: Colors.white38), filled: true, fillColor: color, border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none)));
  Widget _buildChoiceChip(String label) => ChoiceChip(label: Center(child: Text(label)), selected: _selectedGender == label, selectedColor: primaryCyan, onSelected: (val) => setState(() => _selectedGender = val ? label : null), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)), side: BorderSide.none);
  Widget _buildActionButton(String text, Color color, VoidCallback onPressed) => ElevatedButton(onPressed: onPressed, style: ElevatedButton.styleFrom(backgroundColor: color, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)), padding: const EdgeInsets.symmetric(vertical: 15)), child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)));
}