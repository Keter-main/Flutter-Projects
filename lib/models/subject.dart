import 'package:flutter/material.dart';

/// Represents a syllabus module within a [Subject].
class Module {
  final String title;
  final String content;

  const Module({required this.title, required this.content});
}

/// Represents a law course/subject with syllabus details.
class Subject {
  final String title;
  final String code;
  final String subtitle;
  final IconData icon;
  final Color color;
  final double progress;
  final String objectives;
  final List<Module> modules;
  final List<String> recommendedReadings;

  const Subject({
    required this.title,
    required this.code,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.progress,
    required this.objectives,
    required this.modules,
    required this.recommendedReadings,
  });
}
