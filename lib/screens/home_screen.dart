import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/resume_provider.dart';
import '../providers/setting_provider.dart';
import '../services/location_service.dart';
import '../widgets/customization_panel.dart';
import '../widgets/resune_card.dart';


class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String coords = "";

  @override
  void initState() {
    super.initState();
    _loadLocation();
  }

  Future<void> _loadLocation() async {
    final pos = await LocationService.getCurrentPosition();
    setState(() {
      coords = "${pos.latitude}, ${pos.longitude}";
    });
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final resumeAsync = ref.watch(resumeProvider("YourName"));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume App"),
        actions: [Padding(padding: const EdgeInsets.all(8), child: Text(coords))],
      ),
      body: resumeAsync.when(
        data: (resume) => Container(
          color: settings.bgColor,
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              const CustomizationPanel(),
              Expanded(child: ResumeCard(resume: resume, settings: settings)),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text("Error: $e")),
      ),
    );
  }
}