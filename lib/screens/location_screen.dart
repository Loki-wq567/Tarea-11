import 'package:flutter/material.dart';

class LocationScreen extends StatelessWidget {
  static const routeName = '/location';
  const LocationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Local de Votación')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Institución Educativa Emblemática',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              '"Nuestra Señora de Guadalupe"',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.blueGrey.shade100,
                ),
                child: const Center(
                  child: Icon(Icons.map, size: 72, color: Colors.white70),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const _InfoRow(
              label: 'Dirección',
              value: 'Av. Alfonso Ugarte 1227, Cercado de Lima 15001, Perú',
            ),
            const SizedBox(height: 14),
            const _InfoRow(label: 'Mesa', value: 'MESA N° 7'),
            const SizedBox(height: 14),
            const _InfoRow(label: 'Orden', value: 'ORDEN N° 243'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Ver en Google Maps'),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 100,
          child: Text(
            '$label:',
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(child: Text(value)),
      ],
    );
  }
}
