import 'package:flutter/material.dart';

class BibliographyPage extends StatelessWidget {
  final bool useScaffold;
  const BibliographyPage({super.key, this.useScaffold = true});

  @override
  Widget build(BuildContext context) {
    final content = ListView(
      padding: const EdgeInsets.all(16.0),
      children: const [
        Text(
          'Referências Bibliográficas',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        ListTile(
          leading: Icon(Icons.book),
          title: Text('Wannmacher L, Ferreira MBC. Farmacologia Clínica para Dentistas.'),
          subtitle: Text('3. ed. Rio de Janeiro: Guanabara Koogan; 2007.'),
        ),
        ListTile(
          leading: Icon(Icons.book),
          title: Text('Andrade ED. Terapêutica Medicamentosa em Odontologia.'),
          subtitle: Text('3. ed. São Paulo: Artes Médicas; 2014.'),
        ),
        ListTile(
          leading: Icon(Icons.book),
          title: Text('Malamed SF. Manual de Anestesia Local.'),
          subtitle: Text('6. ed. Rio de Janeiro: Elsevier; 2013.'),
        ),
      ],
    );

    if (!useScaffold) {
      return content;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Referências'),
      ),
      body: content,
    );
  }
}
