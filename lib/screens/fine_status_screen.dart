import 'package:flutter/material.dart';

class FineStatusScreen extends StatelessWidget {
  static const routeName = '/fine-status';
  const FineStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estado de Deuda')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Multas Electorales',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Verifica si tienes multas electorales pendientes y conoce cómo regularizarlas.',
            ),
            const SizedBox(height: 20),
            const _FineCard(
              title: 'Omisión al sufragio (No votó)',
              amount: 'S/ 92.00',
              status: 'PENDIENTE',
            ),
            const SizedBox(height: 12),
            const _FineCard(
              title: 'Inasistencia como Miembro de Mesa',
              amount: 'S/ 90.00',
              status: 'PENDIENTE',
            ),
            const SizedBox(height: 24),
            const Text(
              'Regularizar Deuda',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            const Text(
              'Realice el pago de sus multas a través de la plataforma Págalo.pe para habilitar trámites ante el Estado.',
            ),
            const SizedBox(height: 14),
            ElevatedButton(onPressed: () {}, child: const Text('Pagar Multa')),
            const SizedBox(height: 20),
            const Text(
              'Consecuencias',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            const Text('• Restricción para trámites notariales.'),
            const Text('• Impedimento de viaje al exterior.'),
            const Text('• No podrá renovar su DNI.'),
          ],
        ),
      ),
    );
  }
}

class _FineCard extends StatelessWidget {
  final String title;
  final String amount;
  final String status;

  const _FineCard({
    required this.title,
    required this.amount,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    amount,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.redAccent,
                    ),
                  ),
                ],
              ),
            ),
            Chip(
              label: Text(status, style: const TextStyle(color: Colors.white)),
              backgroundColor: Colors.redAccent,
            ),
          ],
        ),
      ),
    );
  }
}
