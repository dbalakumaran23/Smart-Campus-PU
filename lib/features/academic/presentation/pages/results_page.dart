import 'package:flutter/material.dart';

class ResultsPage extends StatelessWidget {
  const ResultsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Examination Results')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSemesterCard(
              'Semester 5 (Fall 2024)',
              '8.5 SGPA',
              true,
              [
                {'subject': 'Computer Networks', 'grade': 'A', 'score': '85'},
                {'subject': 'Operating Systems', 'grade': 'A+', 'score': '92'},
                {'subject': 'Software Engineering', 'grade': 'B+', 'score': '78'},
              ],
            ),
            const SizedBox(height: 16),
            _buildSemesterCard(
              'Semester 4 (Spring 2024)',
              '8.2 SGPA',
              false,
              [],
            ),
             const SizedBox(height: 16),
            _buildSemesterCard(
              'Semester 3 (Fall 2023)',
              '8.0 SGPA',
              false,
              [],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSemesterCard(String title, String gpa, bool isExpanded, List<Map<String, String>> subjects) {
    return Card(
      child: ExpansionTile(
        initiallyExpanded: isExpanded,
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(gpa, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
        children: subjects.map((subject) {
          return ListTile(
            title: Text(subject['subject']!),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getGradeColor(subject['grade']!),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${subject['grade']} (${subject['score']})',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getGradeColor(String grade) {
    if (grade.startsWith('A')) return Colors.green;
    if (grade.startsWith('B')) return Colors.blue;
    return Colors.orange;
  }
}
