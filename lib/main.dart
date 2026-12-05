import 'package:flutter/material.dart';
import 'ui/racer_screen.dart';
import 'ui/judge_coach_screen.dart';

void main() => runApp(const PaRUSApp());

class PaRUSApp extends StatelessWidget {
  const PaRUSApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PaRUS',
      theme: ThemeData.light(useMaterial3: true),
      home: const RoleSelectScreen(),
    );
  }
}

class RoleSelectScreen extends StatefulWidget {
  const RoleSelectScreen({super.key});
  @override
  State<RoleSelectScreen> createState() => _RoleSelectScreenState();
}

class _RoleSelectScreenState extends State<RoleSelectScreen> {
  final _ipCtrl = TextEditingController(text: '192.168.1.100:8000'); // IP вашего ПК с сервером
  final _boatCtrl = TextEditingController(text: 'RUS-1045');
  String _role = 'racer';

  void _enter() {
    final ip = _ipCtrl.text.trim();
    final boatId = _boatCtrl.text.trim();
    Widget next = _role == 'racer'
        ? RacerScreen(serverIp: ip, boatId: boatId)
        : JudgeCoachScreen(serverIp: ip, role: _role);
    Navigator.push(context, MaterialPageRoute(builder: (_) => next));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PaRUS | Выбор роли'), backgroundColor: Colors.black, foregroundColor: Colors.white),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(controller: _ipCtrl, decoration: const InputDecoration(labelText: 'IP сервера (ПК)')),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _role,
              items: const [
                DropdownMenuItem(value: 'racer', child: Text('Гонщик (Яхта Оптимист)')),
                DropdownMenuItem(value: 'judge', child: Text('Судья ГК (Установка знаков)')),
                DropdownMenuItem(value: 'coach', child: Text('Тренер (Контроль и треки)')),
              ],
              onChanged: (v) => setState(() => _role = v!),
              decoration: const InputDecoration(labelText: 'Ваша роль'),
            ),
            if (_role == 'racer') ...[
              const SizedBox(height: 12),
              TextField(controller: _boatCtrl, decoration: const InputDecoration(labelText: 'Номер паруса (например RUS-1045)')),
            ],
            const Spacer(),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white, padding: const EdgeInsets.all(18)),
              onPressed: _enter,
              child: const Text('НАЧАТЬ РАБОТУ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}