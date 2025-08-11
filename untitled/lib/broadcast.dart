import 'package:flutter/material.dart';
import 'package:battery_plus/battery_plus.dart';
import 'dart:async';

class broadcast extends StatefulWidget {
  const broadcast({super.key});

  @override
  State<broadcast> createState() => _broadcastState();
}

class _broadcastState extends State<broadcast> {
  String selectedValue = 'Select';
  final TextEditingController _textController = TextEditingController();
  final StreamController<String> _broadcastController = StreamController<String>.broadcast();
  final Battery _battery = Battery();
  int batteryLevel = 0;
  Timer? batteryTimer;

  @override
  void dispose() {
    _textController.dispose();
    _broadcastController.close();
    batteryTimer?.cancel();
    super.dispose();
  }

  void startBatteryMonitor() {
    batteryTimer?.cancel();
    batteryTimer = Timer.periodic(const Duration(seconds: 3), (timer) async {
      final level = await _battery.batteryLevel;
      setState(() {
        batteryLevel = level;
      });
    });
  }

  void stopBatteryMonitor() {
    batteryTimer?.cancel();
  }

  void handleBroadcast() {
    final message = _textController.text;
    if (message.isNotEmpty) {
      _broadcastController.sink.add(message);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Broadcasted: $message')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Battery monitor only when "Global" is selected
    if (selectedValue == 'Global') {
      startBatteryMonitor();
    } else {
      stopBatteryMonitor();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Broadcast System'),
        backgroundColor: Colors.amber,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: selectedValue,
              isExpanded: true,
              style: const TextStyle(fontSize: 20, color: Colors.black),
              items: <String>['Select', 'custom', 'Global'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedValue = newValue!;
                });
              },
            ),

            const SizedBox(height: 20),

            // Custom selected → Show input + broadcast
            if (selectedValue == 'custom') ...[
              TextField(
                controller: _textController,
                decoration: InputDecoration(
                  labelText: 'Enter text to broadcast',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: handleBroadcast,
                child: Text('Broadcast'),
              ),
              const SizedBox(height: 10),
              StreamBuilder<String>(
                stream: _broadcastController.stream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return Text('📢 Received Broadcast: ${snapshot.data}',
                        style: TextStyle(fontSize: 18));
                  }
                  return Text('No broadcast yet.');
                },
              ),
            ],

            // Global selected → Show battery percentage
            if (selectedValue == 'Global') ...[
              const SizedBox(height: 20),
              Text(
                '🔋 Battery Level: $batteryLevel%',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
