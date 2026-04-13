import 'package:flutter/material.dart';

class VoterResultScreen extends StatelessWidget {
  static const routeName = '/voter-result';
  const VoterResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resultado de Consulta')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SummaryCard(),
            const SizedBox(height: 16),
            const _StatusCard(),
            const SizedBox(height: 16),
            const _ElectionDetailCard(),
            const SizedBox(height: 16),
            const _VotingInfoCard(),
          ],
        ),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Resultados de búsqueda para el DNI 4****892',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            SizedBox(height: 10),
            Text('Nombre Completo', style: TextStyle(color: Colors.black54)),
            SizedBox(height: 4),
            Text(
              'ALEJANDRO SEBASTIÁN VÁSQUEZ MENDOZA',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 14),
            Text('Total Pendiente', style: TextStyle(color: Colors.black54)),
            SizedBox(height: 4),
            Text(
              'S/ 182.00',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.redAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            'Se han detectado obligaciones pendientes de pago.',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 10),
          Text(
            'Accede a los servicios digitales oficiales para ciudadanos. Consulta tu local de votación, trámites y guía electoral de forma segura.',
          ),
        ],
      ),
    );
  }
}

class _ElectionDetailCard extends StatelessWidget {
  const _ElectionDetailCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Detalle de Elecciones',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _detailRow(
              'Elecciones Regionales y Municipales 2022',
              'Miembro de Mesa',
            ),
            const SizedBox(height: 10),
            _detailRow(
              'Elecciones Generales 2021',
              'Omisión al sufragio (No votó)',
            ),
            const SizedBox(height: 10),
            _detailRow(
              'Referéndum Nacional 2018',
              'Registro de participación conforme',
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(subtitle, style: const TextStyle(color: Colors.black54)),
      ],
    );
  }
}

class _VotingInfoCard extends StatelessWidget {
  const _VotingInfoCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'Acciones recomendadas',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            Text('• Muestra tu DNI al personal de mesa.'),
            Text(
              '• Entrega tu DNI a los miembros de mesa para verificar tu identidad en el padrón electoral.',
            ),
            Text('• Puedes usar DNI azul, electrónico o caducado.'),
          ],
        ),
      ),
    );
  }
}
