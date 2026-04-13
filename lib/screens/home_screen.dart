import 'package:flutter/material.dart';
import 'guide_screen.dart';
import 'location_screen.dart';
import 'voter_result_screen.dart';
import 'fine_status_screen.dart';

class HomeScreen extends StatelessWidget {
  static const routeName = '/';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ONPE - Inicio'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bienvenido a la ONPE',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Ingresa tu número de DNI para conocer dónde te toca votar en las próximas elecciones.',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            TextField(
              decoration: InputDecoration(
                labelText: 'Documento de Identidad',
                hintText: 'Ej. 12345678',
                prefixIcon: const Icon(Icons.badge),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, VoterResultScreen.routeName);
              },
              child: const Text('Consultar Local de Votación'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Servicios',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _ServiceCard(
                  label: 'Guía del Votante',
                  icon: Icons.menu_book,
                  onTap: () =>
                      Navigator.pushNamed(context, GuideScreen.routeName),
                ),
                _ServiceCard(
                  label: 'Estado de Deuda',
                  icon: Icons.payments,
                  onTap: () =>
                      Navigator.pushNamed(context, FineStatusScreen.routeName),
                ),
                _ServiceCard(
                  label: 'Local de Votación',
                  icon: Icons.place,
                  onTap: () =>
                      Navigator.pushNamed(context, LocationScreen.routeName),
                ),
                _ServiceCard(
                  label: 'Noticias',
                  icon: Icons.campaign,
                  onTap: () {},
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Recomendaciones',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            const _InfoBlock(
              title: 'Lleva tu propio lapicero azul',
              description:
                  'Usa tinta azul y mantén el distanciamiento social en la fila.',
            ),
            const SizedBox(height: 12),
            const _InfoBlock(
              title: 'Acude en el horario sugerido',
              description:
                  'Evita aglomeraciones siguiendo el horario según el último dígito de tu DNI.',
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 64) / 2,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  icon,
                  size: 28,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 14),
                Text(
                  label,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  final String title;
  final String description;

  const _InfoBlock({required this.title, required this.description});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          Text(
            description,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}
