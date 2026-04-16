import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LocationsTreeScreen extends ConsumerWidget {
  const LocationsTreeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Locations Tree'),
      ),
      body: const Center(
        child: Text('Locations Tree'),
      ),
    );
  }
}
