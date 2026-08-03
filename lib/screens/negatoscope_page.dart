import 'package:flutter/material.dart';

class NegatoscopePage extends StatelessWidget {
  const NegatoscopePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Negatoscópio'),
      ),
      body: Container(
        color: Colors.white,
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.light_mode, size: 100, color: Colors.blueGrey),
              SizedBox(height: 20),
              Text(
                'Negatoscópio Digital',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              Padding(
                padding: EdgeInsets.all(20.0),
                child: Text(
                  'Esta tela pode ser usada para visualização de radiografias aumentando o brilho do dispositivo.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
