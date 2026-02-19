import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScreenSelectorPage extends StatelessWidget {
  const ScreenSelectorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dev Screen Selector')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildLink(context, 'Splash Screen', '/'),
          _buildLink(context, 'Welcome Screen', '/welcome'),
          _buildLink(context, 'Login Screen', '/login'),
          _buildLink(context, 'Guest Dashboard', '/guest'),
          _buildLink(context, 'Student Dashboard', '/student'),
          const Divider(),
          _buildLink(context, 'Notifications', '/notifications'),
          _buildLink(context, 'Profile', '/profile'),
          _buildLink(context, 'Departments', '/departments'),
          _buildLink(context, 'Campus Map', '/map'),
          const Divider(),
          _buildLink(context, 'Timetable', '/academic/timetable'),
          _buildLink(context, 'Results', '/academic/results'),
          const Divider(),
          _buildLink(context, 'Bus Tracking', '/transport/bus'),
          _buildLink(context, 'Digital ID', '/digital-id'),
          const Divider(),
          _buildLink(context, 'Taxi Booking', '/services/taxi'),
          _buildLink(context, 'Food Ordering', '/services/food'),
          const Divider(),
          _buildLink(context, 'Driver Dashboard', '/driver/dashboard'),
          _buildLink(context, 'Vendor Dashboard', '/vendor/dashboard'),
        ],
      ),
    );
  }

  Widget _buildLink(BuildContext context, String title, String path) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward),
        onTap: () => context.push(path),
      ),
    );
  }
}
