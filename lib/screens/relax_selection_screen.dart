import 'package:flutter/material.dart';
import '../models/relax_technique.dart';
import 'techniques/breathing_478_screen.dart';
import 'techniques/stretch_screen.dart';

class RelaxSelectionScreen extends StatelessWidget {
  const RelaxSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Techniki relaksu')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: relaxTechniques.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (_, i) {
          final t = relaxTechniques[i];

          return Card(
            child: ListTile(
              leading: Text(t.icon, style: const TextStyle(fontSize: 26)),
              title: Text(t.name),
              subtitle: Text(t.description),
              trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  if (t.id == 'breathing_478') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const Breathing478Screen(),
                      ),
                    );
                  }
                
                  if (t.id == 'neck_stretch') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const StretchScreen(),
                      ),
                    );
                  }
                },
            ),
          );
        },
      ),
    );
  }
}
