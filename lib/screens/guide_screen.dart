import 'package:flutter/material.dart';

class GuideScreen extends StatelessWidget {
  static const routeName = '/guide';
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guía del Votante')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Guía del Votante',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          const Text(
            'Todo lo que necesitas saber antes del día de las elecciones. Pasos, protocolos y requisitos.',
          ),
          const SizedBox(height: 20),
          const _GuideStep(
            number: '1',
            title: 'Lleva tu DNI físico',
            description:
                'Presenta tu DNI azul, electrónico o caducado para que el personal confirme tu identidad.',
          ),
          const _GuideStep(
            number: '2',
            title: 'Dirígete a la cámara secreta',
            description:
                'Marca con una cruz (+) o aspa (x) el símbolo de tu preferencia dentro del recuadro.',
          ),
          const _GuideStep(
            number: '3',
            title: 'Firma y coloca tu huella',
            description:
                'Deposita tu cédula en el ánfora, firma la lista de electores y coloca tu huella digital.',
          ),
          const SizedBox(height: 18),
          const Text(
            'Protocolos de seguridad',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          const _BulletItem(
            text:
                'Mantén al menos 1.5 metros de distancia entre otros electores.',
          ),
          const _BulletItem(
            text: 'Usa mascarilla si presentas síntomas respiratorios.',
          ),
          const _BulletItem(
            text:
                'Lleva tu propio lapicero azul para mayor rapidez y seguridad sanitaria.',
          ),
        ],
      ),
    );
  }
}

class _GuideStep extends StatelessWidget {
  final String number;
  final String title;
  final String description;

  const _GuideStep({
    required this.number,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: Text(
                number,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(description),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BulletItem extends StatelessWidget {
  final String text;

  const _BulletItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 20)),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
