import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/setting_provider.dart';

class CustomizationPanel extends ConsumerWidget {
  const CustomizationPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider.notifier);

    return Column(
      children: [
        Slider(
          min: 12,
          max: 30,
          value: ref.watch(settingsProvider).fontSize,
          onChanged: (v) => settings.updateFontSize(v),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () => _pickColor(context, (c) => settings.updateFontColor(c)),
              child: const Text("Font Color"),
            ),
            ElevatedButton(
              onPressed: () => _pickColor(context, (c) => settings.updateBgColor(c)),
              child: const Text("Bg Color"),
            ),
          ],
        ),
      ],
    );
  }

  void _pickColor(BuildContext context, Function(Color) onColorPicked) {
    showDialog(
      context: context,
      builder: (ctx) {
        Color pickerColor = Colors.blue;
        return AlertDialog(
          title: const Text("Pick a color"),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: pickerColor,
              onColorChanged: (c) => pickerColor = c,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                onColorPicked(pickerColor);
                Navigator.pop(ctx);
              },
              child: const Text("Select"),
            )
          ],
        );
      },
    );
  }
}