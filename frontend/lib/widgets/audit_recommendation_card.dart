import 'package:flutter/material.dart';

class AuditRecommendationCard extends StatelessWidget {
  final int weakPasswords;
  final int reusedPasswords;
  final int strongPasswords;
  final int uniquePasswords;

  const AuditRecommendationCard({
    super.key,
    required this.weakPasswords,
    required this.reusedPasswords,
    required this.strongPasswords,
    required this.uniquePasswords,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> recommendations = [];

    if (weakPasswords > 0) {
      recommendations.add(
        buildTile(
          Icons.warning_amber_rounded,
          Colors.orange,
          '$weakPasswords weak password(s) detected',
          'Replace weak passwords with stronger ones.',
        ),
      );
    }

    if (reusedPasswords > 0) {
      recommendations.add(
        buildTile(
          Icons.copy_all_rounded,
          Colors.red,
          '$reusedPasswords reused password(s) found',
          'Avoid using the same password for multiple accounts.',
        ),
      );
    }

    if (strongPasswords > 0) {
      recommendations.add(
        buildTile(
          Icons.verified_user,
          Colors.green,
          '$strongPasswords strong password(s)',
          'Great! Continue using strong passwords.',
        ),
      );
    }

    recommendations.add(
      buildTile(
        Icons.lock_outline,
        Colors.blue,
        '$uniquePasswords unique password(s)',
        'Unique passwords greatly improve account security.',
      ),
    );

    if (weakPasswords == 0 && reusedPasswords == 0) {
      recommendations.add(
        buildTile(
          Icons.emoji_events,
          Colors.teal,
          'Excellent Security',
          'Your password vault follows recommended security practices.',
        ),
      );
    }

    return Card(
      elevation: 3,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.fact_check, color: Colors.blue),

                SizedBox(width: 10),

                Text(
                  'Security Recommendations',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 20),

            ...recommendations,
          ],
        ),
      ),
    );
  }

  Widget buildTile(IconData icon, Color color, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
