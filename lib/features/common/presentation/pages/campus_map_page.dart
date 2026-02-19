import 'package:flutter/material.dart';

class CampusMapPage extends StatelessWidget {
  const CampusMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Map')),
      body: Column(
        children: [
          Expanded(
            child: Container(
              color: Colors.grey[200],
              child: Stack(
                children: [
                  const Center(child: Text('Map View Placeholder', style: TextStyle(color: Colors.grey))),
                  // Simulate markers
                  Positioned(
                    top: 100,
                    left: 50,
                    child: _buildMarker('Admin Block', Colors.red),
                  ),
                  Positioned(
                    top: 250,
                    right: 80,
                    child: _buildMarker('Library', Colors.blue),
                  ),
                   Positioned(
                    bottom: 150,
                    left: 120,
                    child: _buildMarker('Canteen', Colors.orange),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(children: [Icon(Icons.location_city, color: Colors.red), Text('Admin')]),
                Column(children: [Icon(Icons.library_books, color: Colors.blue), Text('Library')]),
                Column(children: [Icon(Icons.restaurant, color: Colors.orange), Text('Food')]),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildMarker(String label, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4), boxShadow: const [BoxShadow(blurRadius: 4, color: Colors.black12)]),
          child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ),
        Icon(Icons.location_on, color: color, size: 36),
      ],
    );
  }
}
