import 'package:flutter/material.dart';

import 'security_score_card.dart';
import 'reused_password_alert.dart';

class DashboardHeader extends StatelessWidget {
  final int securityScore;

  final int weakPasswords;

  final int reusedCount;

  final int strongPasswords;

  final int uniquePasswords;

  final List<Map<String, dynamic>> reusedPasswords;

  final TextEditingController searchController;

  final Function(String) onSearch;

  const DashboardHeader({
    super.key,
    required this.securityScore,
    required this.weakPasswords,
    required this.reusedCount,
    required this.strongPasswords,
    required this.uniquePasswords,
    required this.reusedPasswords,
    required this.searchController,
    required this.onSearch,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SecurityScoreCard(
          score: securityScore,
          weakPasswords: weakPasswords,
          reusedPasswords: reusedCount,
          strongPasswords: strongPasswords,
          uniquePasswords: uniquePasswords,
        ),

        ReusedPasswordAlert(reusedPasswords: reusedPasswords),

        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: searchController,
            onChanged: onSearch,
            decoration: InputDecoration(
              hintText: 'Search Passwords...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
