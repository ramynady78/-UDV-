import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileFormPage(),
      theme: ThemeData(useMaterial3: true),
    );
  }
}

enum Gender { male, female }

class ProfileFormPage extends StatefulWidget {
  const ProfileFormPage({super.key});

  @override
  State<ProfileFormPage> createState() => _ProfileFormPageState();
}

class _ProfileFormPageState extends State<ProfileFormPage> {
  final _lastNameCtrl = TextEditingController();
  final _firstNameCtrl = TextEditingController();
  final _middleNameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  int _age = 18;
  Gender? _gender;
  bool _agreed = false;

  Color get _phoneColor => _phoneCtrl.text.length == 11 ? Colors.green : Colors.red;

  void _incAge() => setState(() => _age = (_age + 1).clamp(0, 100));
  void _decAge() => setState(() => _age = (_age - 1).clamp(0, 100));

  @override
  void dispose() {
    _lastNameCtrl.dispose();
    _firstNameCtrl.dispose();
    _middleNameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    // هنا تقدر تطبع/تشيّك البيانات
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Отправлено!')),
    );
  }

  Widget _fieldTitle(String text) => Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Анкета')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _fieldTitle('Фамилия'),
            TextField(
              controller: _lastNameCtrl,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),

            _fieldTitle('Имя'),
            TextField(
              controller: _firstNameCtrl,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),

            _fieldTitle('Отчество'),
            TextField(
              controller: _middleNameCtrl,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),

            _fieldTitle('Возраст'),
            Row(
              children: [
                IconButton(onPressed: _decAge, icon: const Icon(Icons.remove)),
                SizedBox(
                  width: 50,
                  child: Center(child: Text('$_age', style: const TextStyle(fontSize: 16))),
                ),
                IconButton(onPressed: _incAge, icon: const Icon(Icons.add)),
              ],
            ),
            Slider(
              value: _age.toDouble(),
              min: 0,
              max: 100,
              divisions: 100,
              label: '$_age',
              onChanged: (v) => setState(() => _age = v.round()),
            ),

            _fieldTitle('Номер телефона'),
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              onChanged: (_) => setState(() {}), // لتحديث اللون
              style: TextStyle(color: _phoneColor, fontSize: 16),
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                hintText: '11 цифр',
                helperText: 'Длина: ${_phoneCtrl.text.length}/11',
                helperStyle: TextStyle(color: _phoneColor),
              ),
            ),

            _fieldTitle('Пол'),
            RadioListTile<Gender>(
              title: const Text('Мужской'),
              value: Gender.male,
              groupValue: _gender,
              onChanged: (v) => setState(() => _gender = v),
            ),
            RadioListTile<Gender>(
              title: const Text('Женский'),
              value: Gender.female,
              groupValue: _gender,
              onChanged: (v) => setState(() => _gender = v),
            ),

            _fieldTitle('Согласие с условиями'),
            SwitchListTile(
              title: const Text('Я согласен(на)'),
              value: _agreed,
              onChanged: (v) => setState(() => _agreed = v),
            ),

            const SizedBox(height: 10),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: _agreed ? _submit : null, // فعال فقط مع السويتش
                child: const Text('Отправить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
