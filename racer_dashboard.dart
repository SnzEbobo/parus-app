import 'package:flutter/material.dart';
import 'dart:async';

class RacerDashboard extends StatefulWidget {
  final String sailNumber; // Например, "RUS 1045"
  const RacerDashboard({Key? key, required this.sailNumber}) : super(key: key);

  @override
  _RacerDashboardState createState() => _RacerDashboardState();
}

class _RacerDashboardState extends State<RacerDashboard> {
  int _secondsToStart = 300; // 5 минут
  Timer? _timer;
  
  // Данные с GPS и ESP32
  double sog = 4.2;          // Скорость (узлы)
  int cog = 145;             // Курс (градусы)
  double distToLine = 18.5;  // Метров до стартовой линии
  double heelAngle = 4.0;    // Крен (градусы)
  double rudderAngle = -2.0; // Руль от ESP32 (градусы)

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_secondsToStart > 0) _secondsToStart--;
      });
    });
  }

  // Кнопка SYNC (округление до ближайшей минуты по сигналу судьи)
  void _syncTimer() {
    setState(() {
      int minutes = (_secondsToStart / 60).round();
      _secondsToStart = minutes * 60;
    });
  }

  String _formatTime(int totalSeconds) {
    int m = totalSeconds ~/ 60;
    int s = totalSeconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    bool isOCS = distToLine < 0; // Фальстарт

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text('PaRUS | ${widget.sailNumber}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.cloud_upload, color: Colors.greenAccent), onPressed: () {}),
        ],
      ),
      body: Column(
        children: [
          // Блок 1: Таймер старта
          Container(
            color: _secondsToStart <= 60 ? Colors.amber.shade200 : Colors.grey.shade200,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatTime(_secondsToStart),
                  style: const TextStyle(fontSize: 56, fontWeight: FontWeight.w900, color: Colors.black),
                ),
                Column(
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
                      onPressed: _startTimer,
                      child: const Text('START', style: TextStyle(color: Colors.white, fontSize: 18)),
                    ),
                    OutlinedButton(
                      onPressed: _syncTimer,
                      child: const Text('SYNC', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                    ),
                  ],
                )
              ],
            ),
          ),

          // Блок 2: Дистанция до линии старта
          Container(
            width: double.infinity,
            color: isOCS ? Colors.red.shade700 : Colors.black,
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text(
                  isOCS ? 'OCS (ФАЛЬСТАРТ)' : 'ДО ЛИНИИ СТАРТА',
                  style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${distToLine.abs().toStringAsFixed(1)} м',
                  style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          // Блок 3: Скорость (SOG) и Курс (COG)
          Expanded(
            child: Row(
              children: [
                _buildMetricBox('SOG (узлы)', sog.toStringAsFixed(1)),
                Container(width: 2, color: Colors.black),
                _buildMetricBox('COG (°)', '$cog°'),
              ],
            ),
          ),
          Container(height: 2, color: Colors.black),

          // Блок 4: Датчики (Крен с телефона + Руль с ESP32)
          Expanded(
            child: Row(
              children: [
                _buildMetricBox('КРЕН', '${heelAngle.toStringAsFixed(0)}°'),
                Container(width: 2, color: Colors.black),
                _buildMetricBox('РУЛЬ (ESP32)', '${rudderAngle.toStringAsFixed(0)}°'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetricBox(String label, String value) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.black54)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 52, fontWeight: FontWeight.w900, color: Colors.black)),
        ],
      ),
    );
  }
}
