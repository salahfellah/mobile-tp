import 'package:flutter/material.dart';

import '../../models/smart_device.dart';
import '../../widgets/device_toggle_card.dart';
import '../../widgets/power_usage_card.dart';
import '../../widgets/reactive_slider_card.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late final ValueNotifier<double> _brightnessNotifier;

  final List<SmartDevice> _devices = <SmartDevice>[
    const SmartDevice(
      title: 'Smart Lights',
      subtitle: 'Living room ambience',
      icon: Icons.lightbulb_rounded,
      accentColor: Color(0xFFFFC145),
      isActive: true,
    ),
    const SmartDevice(
      title: 'Air Conditioner',
      subtitle: 'Bedroom comfort mode',
      icon: Icons.ac_unit_rounded,
      accentColor: Color(0xFF48BFE3),
      isActive: false,
    ),
    const SmartDevice(
      title: 'Wi-Fi Hub',
      subtitle: 'Ultra-fast mesh online',
      icon: Icons.wifi_rounded,
      accentColor: Color(0xFF7C5CFC),
      isActive: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _brightnessNotifier = ValueNotifier<double>(62);
  }

  @override
  void dispose() {
    _brightnessNotifier.dispose();
    super.dispose();
  }

  int get _activeDeviceCount =>
      _devices.where((SmartDevice device) => device.isActive).length;

  void _toggleDevice(int index, bool value) {
    setState(() {
      _devices[index] = _devices[index].copyWith(isActive: value);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Home'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 18),
            child: CircleAvatar(
              backgroundColor: Color(0xFFE4ECFF),
              child: Icon(Icons.person_rounded, color: Color(0xFF2D6BFF)),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          children: [
            Text(
              'Welcome back',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Keep every room balanced and efficient.',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            PowerUsageCard(
              activeDeviceCount: _activeDeviceCount,
              totalDeviceCount: _devices.length,
            ),
            const SizedBox(height: 20),
            for (int index = 0; index < _devices.length; index++) ...[
              DeviceToggleCard(
                device: _devices[index],
                onChanged: (bool value) => _toggleDevice(index, value),
              ),
              if (index != _devices.length - 1) const SizedBox(height: 16),
            ],
            const SizedBox(height: 20),
            ReactiveSliderCard(valueNotifier: _brightnessNotifier),
          ],
        ),
      ),
    );
  }
}
