import 'package:flutter/material.dart';

class GuestHomePage extends StatelessWidget {
  const GuestHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Guest Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.login),
            onPressed: () {
              // Navigate to Login? Or logoutGuest?
              // Ideally logout guest means clearing guest state, effectively "logout"
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildSectionTitle('Public Announcements'),
              _buildAnnouncementCard('University Convocation Date Announced', '12 Oct 2025'),
              _buildAnnouncementCard('Campus Open Day', '15 Oct 2025'),
              const SizedBox(height: 20),
              _buildSectionTitle('Campus Map'),
              Container(
                height: 200,
                color: Colors.grey[300],
                alignment: Alignment.center,
                child: const Text('Map Placeholder (Static)'),
              ),
              const SizedBox(height: 20),
              _buildSectionTitle('Departments'),
               // Placeholder for departments list
               const Card(child: ListTile(title: Text('Computer Science'), subtitle: Text('Block A'))),
               const Card(child: ListTile(title: Text('Electronics'), subtitle: Text('Block B'))),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Depts'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Map'),
          BottomNavigationBarItem(icon: Icon(Icons.login), label: 'Login'),
        ],
        onTap: (index) {
          // Handle navigation
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildAnnouncementCard(String title, String date) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(date),
        leading: const Icon(Icons.announcement),
      ),
    );
  }
}
