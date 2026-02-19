import 'package:flutter/material.dart';

class DepartmentListPage extends StatelessWidget {
  const DepartmentListPage({super.key});

  @override
  Widget build(BuildContext context) {
    final departments = [
      {'name': 'Computer Science & Engineering', 'block': 'A Block', 'head': 'Dr. Sharma'},
      {'name': 'Electronics & Communication', 'block': 'B Block', 'head': 'Dr. Verma'},
      {'name': 'Mechanical Engineering', 'block': 'C Block', 'head': 'Dr. Singh'},
      {'name': 'Civil Engineering', 'block': 'D Block', 'head': 'Dr. Gupta'},
      {'name': 'Business Administration', 'block': 'E Block', 'head': 'Dr. Kahn'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Departments')),
      body: ListView.builder(
        itemCount: departments.length,
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          final dept = departments[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(dept['name']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(dept['block']!),
                      const SizedBox(width: 16),
                      const Icon(Icons.person, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('HOD: ${dept['head']}'),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
