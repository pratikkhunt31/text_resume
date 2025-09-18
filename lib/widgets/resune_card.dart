import 'package:flutter/material.dart';

import '../models/resume.dart';
import '../providers/setting_provider.dart';

class ResumeCard extends StatelessWidget {
  final Resume resume;
  final Settings settings;

  const ResumeCard({super.key, required this.resume, required this.settings});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: settings.bgColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [BoxShadow(color: Colors.grey.shade300, blurRadius: 5)],
        ),
        child: DefaultTextStyle(
          style: TextStyle(fontSize: settings.fontSize, color: settings.fontColor),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(resume.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text("Summary: ${resume.summary}"),
              const Divider(),
              const Text("Skills:", style: TextStyle(fontWeight: FontWeight.bold)),
              ...resume.skills.map((s) => Text("• $s")),
              const Divider(),
              const Text("Projects:", style: TextStyle(fontWeight: FontWeight.bold)),
              ...resume.projects.map((p) => Text("• ${p.title} - ${p.description}")),
            ],
          ),
        ),
      ),
    );
  }
}