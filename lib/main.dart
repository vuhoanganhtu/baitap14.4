import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Game Settings',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const GameSettingsScreen(),
    );
  }
}

class GameSettingsScreen extends StatefulWidget {
  const GameSettingsScreen({super.key});

  @override
  State<GameSettingsScreen> createState() => _GameSettingsScreenState();
}

class _GameSettingsScreenState extends State<GameSettingsScreen> {
  // Biến trạng thái
  bool _isSoundOn = false;
  bool _isAutoSaveOn = false; // Đổi tên biến cho phù hợp với chức năng mới
  double _volume = 0.3; // Mặc định 30% như trong ảnh

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  // Hàm tải cấu hình đã lưu
  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isSoundOn = prefs.getBool('sound_on') ?? false;
      _isAutoSaveOn = prefs.getBool('auto_save_on') ?? false; // Key mới
      _volume = prefs.getDouble('volume_level') ?? 0.3;
    });
  }

  // Hàm lưu cấu hình
  Future<void> _saveSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) {
      await prefs.setBool(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cấu hình game đố vui"), // Tiêu đề đã sửa
        centerTitle: true,
        backgroundColor: Colors.blue[100],
      ),
      body: ListView(
        children: [
          // 1. Âm thanh
          SwitchListTile(
            title: const Text("Âm thanh"),
            subtitle: const Text("Bật"),
            value: _isSoundOn,
            onChanged: (bool value) {
              setState(() {
                _isSoundOn = value;
              });
              _saveSetting('sound_on', value);
            },
          ),
          const Divider(height: 1),

          // 2. Điểm cao nhất
          ListTile(
            title: const Text("Điểm cao nhất (3500)"), // Sửa chính tả "Diểm" -> "Điểm"
            leading: const Icon(Icons.star, color: Colors.orange),
          ),
          const Divider(height: 1),

          // 3. Tự động lưu game (Đã đổi tên)
          SwitchListTile(
            title: const Text("Tự động lưu game"),
            subtitle: const Text("Bật"),
            value: _isAutoSaveOn,
            onChanged: (bool value) {
              setState(() {
                _isAutoSaveOn = value;
              });
              _saveSetting('auto_save_on', value);
            },
          ),
          const Divider(height: 1),

          // 4. Thanh trượt Volume
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Volume",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "${(_volume * 100).toInt()}%",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Slider(
                  value: _volume,
                  min: 0,
                  max: 1,
                  divisions: 10,
                  label: '${(_volume * 100).round()}',
                  onChanged: (double value) {
                    setState(() {
                      _volume = value;
                    });
                    _saveSetting('volume_level', value);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}