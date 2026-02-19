import 'package:flutter/material.dart';

class TimetablePage extends StatelessWidget {
  const TimetablePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5, // Mon-Fri
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Timetable'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Mon'),
              Tab(text: 'Tue'),
              Tab(text: 'Wed'),
              Tab(text: 'Thu'),
              Tab(text: 'Fri'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildDaySchedule('Monday'),
            _buildDaySchedule('Tuesday'),
            _buildDaySchedule('Wednesday'),
            _buildDaySchedule('Thursday'),
            _buildDaySchedule('Friday'),
          ],
        ),
      ),
    );
  }

  Widget _buildDaySchedule(String day) {
    // Dummy usage of day to vary content slightly
    final isMonWedFri = ['Monday', 'Wednesday', 'Friday'].contains(day);

    final subjects = isMonWedFri
        ? [
            {'time': '09:00 AM', 'subject': 'Computer Networks', 'room': 'LH-101', 'faculty': 'Dr. Alan'},
            {'time': '11:00 AM', 'subject': 'Operating Systems', 'room': 'LH-102', 'faculty': 'Dr. Grace'},
            {'time': '02:00 PM', 'subject': 'Lab: Networks', 'room': 'Lab-2', 'faculty': 'Prof. Linus'},
          ]
        : [
            {'time': '10:00 AM', 'subject': 'Software Engineering', 'room': 'LH-103', 'faculty': 'Dr. Ada'},
            {'time': '01:00 PM', 'subject': 'Database Mgmt', 'room': 'LH-104', 'faculty': 'Dr. Codd'},
          ];

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: subjects.length,
      itemBuilder: (context, index) {
        final item = subjects[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Column(
                  children: [
                    Text(item['time']!.split(' ')[0], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    Text(item['time']!.split(' ')[1], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                const SizedBox(width: 16),
                Container(width: 1, height: 40, color: Colors.grey.shade300),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['subject']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      const SizedBox(height: 4),
                      Text('${item['faculty']} • ${item['room']}', style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
