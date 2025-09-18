import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

class Settings {
  final double fontSize;
  final Color fontColor;
  final Color bgColor;

  Settings({required this.fontSize, required this.fontColor, required this.bgColor});
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, Settings>((ref) {
  return SettingsNotifier();
});

class SettingsNotifier extends StateNotifier<Settings> {
  static const String boxName = "settingsBox";

  SettingsNotifier()
      : super(Settings(fontSize: 18, fontColor: Colors.black, bgColor: Colors.white)) {
    _loadSettings();
  }

  void _loadSettings() async {
    final box = await Hive.openBox(boxName);
    state = Settings(
      fontSize: box.get('fontSize', defaultValue: 18.0),
      fontColor: Color(box.get('fontColor', defaultValue: Colors.black.value)),
      bgColor: Color(box.get('bgColor', defaultValue: Colors.white.value)),
    );
  }

  void updateFontSize(double size) async {
    final box = await Hive.openBox(boxName);
    box.put('fontSize', size);
    state = Settings(fontSize: size, fontColor: state.fontColor, bgColor: state.bgColor);
  }

  void updateFontColor(Color color) async {
    final box = await Hive.openBox(boxName);
    box.put('fontColor', color.value);
    state = Settings(fontSize: state.fontSize, fontColor: color, bgColor: state.bgColor);
  }

  void updateBgColor(Color color) async {
    final box = await Hive.openBox(boxName);
    box.put('bgColor', color.value);
    state = Settings(fontSize: state.fontSize, fontColor: state.fontColor, bgColor: color);
  }
}