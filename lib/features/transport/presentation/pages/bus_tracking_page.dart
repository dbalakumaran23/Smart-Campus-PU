import 'package:flutter/material.dart';

class BusTrackingPage extends StatelessWidget {
  const BusTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Campus Transport'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Routes'),
              Tab(text: 'Live Map'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildRouteList(),
            _buildLiveMap(),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteList() {
    final routes = [
      {'route': 'Route 101', 'status': 'On Time', 'eta': '5 mins', 'stops': 'City Center - Campus'},
      {'route': 'Route 102', 'status': 'Delayed (10m)', 'eta': '25 mins', 'stops': 'North Station - Campus'},
      {'route': 'Route 103', 'status': 'On Time', 'eta': '12 mins', 'stops': 'South Mall - Campus'},
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: routes.length,
      itemBuilder: (context, index) {
        final route = routes[index];
        final isDelayed = route['status']!.contains('Delayed');
        return Card(
          child: ListTile(
            leading: Icon(Icons.directions_bus, color: isDelayed ? Colors.red : Colors.green, size: 32),
            title: Text(route['route']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(route['stops']!),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(route['eta']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text(route['status']!, style: TextStyle(color: isDelayed ? Colors.red : Colors.green, fontSize: 12)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLiveMap() {
    return Container(
      color: Colors.grey[200],
      child: Stack(
        children: [
          const Center(child: Text('Live Bus Tracking Map Placeholder')),
          Positioned(
            top: 200,
            left: 100,
            child: _buildBusMarker('101', Colors.green),
          ),
           Positioned(
            bottom: 200,
            right: 80,
            child: _buildBusMarker('102', Colors.red),
          ),
        ],
      ),
    );
  }

  Widget _buildBusMarker(String route, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
          child: Text(route, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
        Icon(Icons.directions_bus, color: color, size: 32),
      ],
    );
  }
}
