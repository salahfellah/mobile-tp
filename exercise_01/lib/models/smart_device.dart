import 'package:flutter/material.dart';

class SmartDevice {
  const SmartDevice({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.isActive,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final bool isActive;

  SmartDevice copyWith({bool? isActive}) {
    return SmartDevice(
      title: title,
      subtitle: subtitle,
      icon: icon,
      accentColor: accentColor,
      isActive: isActive ?? this.isActive,
    );
  }
}
