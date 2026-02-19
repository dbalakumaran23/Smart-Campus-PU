import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../features/auth/presentation/logic/auth_notifier.dart';
import '../../../../core/theme/clay_theme.dart';

class StudentHomePage extends ConsumerStatefulWidget {
  const StudentHomePage({super.key});

  @override
  ConsumerState<StudentHomePage> createState() => _StudentHomePageState();
}

class _StudentHomePageState extends ConsumerState<StudentHomePage> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    _StudentHomeContent(),
    Center(child: Text('Notifications Screen')), // Placeholder
    Center(child: Text('Services Screen')), // Placeholder
    Center(child: Text('Forum Screen')), // Placeholder
    Center(child: Text('Profile Screen')), // Placeholder
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppClayTheme.baseColor,
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        backgroundColor: AppClayTheme.baseColor,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
               ref.read(authStateProvider.notifier).logout();
            },
          ),
        ],
      ),
      body: _widgetOptions.elementAt(_selectedIndex),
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
          type: BottomNavigationBarType.fixed,
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifs'),
            BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Services'),
            BottomNavigationBarItem(icon: Icon(Icons.forum), label: 'Forum'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
          currentIndex: _selectedIndex,
          selectedItemColor: AppClayTheme.primaryColor,
          unselectedItemColor: Colors.grey,
          onTap: _onItemTapped,
        ),
      ),
    );
  }
}

class _StudentHomeContent extends StatelessWidget {
  const _StudentHomeContent();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPriorityCard(),
          const SizedBox(height: 30),
          Padding(
            padding: const EdgeInsets.only(left: 8.0, bottom: 16.0),
            child: Text(
              'Quick Actions',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            children: const [
              _QuickActionCard(icon: Icons.calendar_month, label: 'Timetable'),
              _QuickActionCard(icon: Icons.grade, label: 'Results'),
              _QuickActionCard(icon: Icons.directions_bus, label: 'Transport'),
              _QuickActionCard(icon: Icons.local_taxi, label: 'Taxi'),
              _QuickActionCard(icon: Icons.restaurant, label: 'Food'),
              _QuickActionCard(icon: Icons.badge, label: 'ID Card'),
            ],
          ),
          const SizedBox(height: 30),
          const _ExamScheduleCard(),
        ],
      ),
    );
  }

  Widget _buildPriorityCard() {
    return ClayCard(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            ClayContainer(
              height: 50,
              width: 50,
              borderRadius: 25,
              depth: -10,
              color: AppClayTheme.baseColor,
              child: const Icon(Icons.warning_amber_rounded, color: Colors.red),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Exam Registration', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red[900], fontSize: 16)),
                  const SizedBox(height: 4),
                  const Text('Closing soon! Register by tomorrow 5 PM.', style: TextStyle(color: Colors.black87)),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickActionCard({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (label == 'Timetable') context.push('/academic/timetable');
        if (label == 'Results') context.push('/academic/results');
        if (label == 'Transport') context.push('/transport/bus');
        if (label == 'ID Card') context.push('/digital-id');
        if (label == 'Taxi') context.push('/services/taxi');
        if (label == 'Food') context.push('/services/food');
      },
      child: ClayCard(
        borderRadius: 16,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: AppClayTheme.primaryColor),
            const SizedBox(height: 12),
            Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class _ExamScheduleCard extends StatelessWidget {
  const _ExamScheduleCard();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Padding(
            padding: const EdgeInsets.only(left: 8.0, bottom: 16.0),
            child: Text(
              'Upcoming Exams',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
          ),
        ClayCard(
          borderRadius: 20,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                _buildExamItem('Computer Networks', '18 Oct, 10:00 AM'),
                const Divider(height: 30),
                _buildExamItem('Software Engineering', '20 Oct, 02:00 PM'),
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildExamItem(String subject, String time) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(subject, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 4),
              Text(time, style: const TextStyle(color: Colors.grey, fontSize: 13)),
            ],
        ),
        const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      ],
    );
  }
}
