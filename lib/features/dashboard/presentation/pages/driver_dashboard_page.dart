import 'package:flutter/material.dart';
import '../../../../core/theme/clay_theme.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../transport/presentation/logic/bus_tracking_notifier.dart';

class DriverDashboardPage extends ConsumerStatefulWidget {
  const DriverDashboardPage({super.key});

  @override
  ConsumerState<DriverDashboardPage> createState() => _DriverDashboardPageState();
}

class _DriverDashboardPageState extends ConsumerState<DriverDashboardPage> {
  // Local state for immediate UI feedback, but we should rely on provider/backend for truth ideally.
  // For now, mapping switch to tracking state.
  
  @override
  Widget build(BuildContext context) {
    final trackingState = ref.watch(busTrackingProvider);
    final isAvailable = trackingState.isTracking;

    // Listen for errors
    ref.listen(busTrackingProvider, (previous, next) {
      final error = next.error;
      if (error != null) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
      }
    });

    return Scaffold(
      backgroundColor: AppClayTheme.baseColor,
      appBar: AppBar(
        title: const Text('Driver Dashboard'),
        backgroundColor: AppClayTheme.baseColor,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: ClayCard(
              borderRadius: 20,
              color: isAvailable ? Colors.green[100] : Colors.red[100],
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isAvailable ? 'You are Online' : 'You are Offline',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isAvailable ? Colors.green[800] : Colors.red[800],
                      ),
                    ),
                    ClayContainer(
                      depth: isAvailable ? -20 : 20,
                      borderRadius: 30,
                      color: isAvailable ? Colors.green[100] : Colors.red[100],
                      height: 40,
                      child: Switch(
                        value: isAvailable,
                        onChanged: (val) {
                          if (val) {
                            // Start tracking
                            // Hardcoded bus ID for now as per plan assumption
                            ref.read(busTrackingProvider.notifier).startTracking('BUS-101'); 
                          } else {
                            ref.read(busTrackingProvider.notifier).stopTracking();
                          }
                        },
                        activeColor: Colors.green,
                        inactiveThumbColor: Colors.red,
                        trackColor: MaterialStateProperty.all(Colors.transparent),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: isAvailable ? _buildRequestsList() : Center(
              child: ClayCard(
                borderRadius: 20,
                child: const Padding(
                  padding: EdgeInsets.all(30.0),
                  child: Text('Go Online to receive rides', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: ClayContainer(
        color: AppClayTheme.baseColor,
        height: 80,
        depth: 20,
        spread: 0,
        customBorderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        child: BottomNavigationBar(
           elevation: 0,
          backgroundColor: Colors.transparent,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.history), label: 'Trips'),
            BottomNavigationBarItem(icon: Icon(Icons.attach_money), label: 'Earnings'),
          ],
            selectedItemColor: AppClayTheme.primaryColor,
             unselectedItemColor: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildRequestsList() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8.0, bottom: 10),
          child: Text(
            'Incoming Requests',
             style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 10),
        _buildRequestCard('Aarav Sharma', 'S Block Hostels -> Main Gate', '₹150'),
        _buildRequestCard('Priya Patel', 'Library -> Girls Hostel', '₹80'),
      ],
    );
  }

  Widget _buildRequestCard(String name, String route, String price) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
      child: ClayCard(
        borderRadius: 20,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Row(
                children: [
                   ClayContainer(
                    height: 50,
                    width: 50,
                    borderRadius: 25,
                    depth: 10,
                    child: const Icon(Icons.person, color: Colors.grey),
                   ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: 4),
                        Text(route, style: const TextStyle(fontSize: 13, color: Colors.grey)),
                      ],
                    ),
                  ),
                  Text(price, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(child: ClayButton(text: 'Decline', onPressed: () {}, color: Colors.white)), 
                  const SizedBox(width: 16),
                  Expanded(child: ClayButton(text: 'Accept', onPressed: () {}, color: AppClayTheme.successColor)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
