import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NotificationListPage extends StatelessWidget {
  const NotificationListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Notifications'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'All'),
              Tab(text: 'Academic'),
              Tab(text: 'Transport'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildNotificationList(context, 'all'),
            _buildNotificationList(context, 'academic'),
            _buildNotificationList(context, 'transport'),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationList(BuildContext context, String category) {
    final notifications = [
      {
        'id': '1',
        'title': 'Exam Schedule Released',
        'body': 'The final exam schedule for Fall 2025 has been released. Check your dashboard.',
        'date': '2 hours ago',
        'category': 'academic',
        'priority': 'high',
      },
      {
        'id': '2',
        'title': 'Bus 101 Delay',
        'body': 'Bus 101 is running 15 minutes late due to traffic.',
        'date': '5 hours ago',
        'category': 'transport',
        'priority': 'medium',
      },
      {
        'id': '3',
        'title': 'Library Maintenance',
        'body': 'Main library will be closed for maintenance on Sunday.',
        'date': '1 day ago',
        'category': 'general',
        'priority': 'low',
      },
    ];

    final filtered = category == 'all'
        ? notifications
        : notifications.where((n) => n['category'] == category).toList();

    return ListView.builder(
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final notif = filtered[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: Icon(
              notif['category'] == 'academic'
                  ? Icons.school
                  : notif['category'] == 'transport'
                      ? Icons.directions_bus
                      : Icons.info,
              color: Colors.deepPurple,
            ),
            title: Text(notif['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notif['body']!, maxLines: 2, overflow: TextOverflow.ellipsis),
                const SizedBox(height: 4),
                Text(notif['date']!, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
            onTap: () => context.push('/notifications/detail', extra: notif),
          ),
        );
      },
    );
  }
}
