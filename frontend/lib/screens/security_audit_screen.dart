import 'package:flutter/material.dart';

import '../widgets/risk_level_card.dart';
import '../widgets/audit_recommendation_card.dart';

class SecurityAuditScreen extends StatelessWidget {
  final int securityScore;
  final int weakPasswords;
  final int reusedPasswords;
  final int strongPasswords;
  final int uniquePasswords;

  const SecurityAuditScreen({
    super.key,
    required this.securityScore,
    required this.weakPasswords,
    required this.reusedPasswords,
    required this.strongPasswords,
    required this.uniquePasswords,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Security Audit')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            Card(
              elevation: 4,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),

              child: Padding(
                padding: const EdgeInsets.all(25),

                child: Column(
                  children: [
                    const Text(
                      'Overall Security Score',

                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: 180,

                      height: 180,

                      child: CircularProgressIndicator(
                        value: securityScore / 100,

                        strokeWidth: 12,

                        backgroundColor: Colors.grey.shade300,

                        color: securityScore >= 80
                            ? Colors.green
                            : securityScore >= 50
                            ? Colors.orange
                            : Colors.red,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      "$securityScore / 100",

                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            RiskLevelCard(score: securityScore),

            const SizedBox(height: 15),

            Card(
              elevation: 3,

              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    const Text(
                      "Security Statistics",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    const SizedBox(height: 20),

                    buildRow(
                      Icons.warning,
                      Colors.orange,
                      "Weak Passwords",
                      weakPasswords.toString(),
                    ),

                    buildRow(
                      Icons.copy,
                      Colors.red,
                      "Reused Passwords",
                      reusedPasswords.toString(),
                    ),

                    buildRow(
                      Icons.verified,
                      Colors.green,
                      "Strong Passwords",
                      strongPasswords.toString(),
                    ),

                    buildRow(
                      Icons.lock,
                      Colors.blue,
                      "Unique Passwords",
                      uniquePasswords.toString(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 15),

            AuditRecommendationCard(
              weakPasswords: weakPasswords,
              reusedPasswords: reusedPasswords,
              strongPasswords: strongPasswords,
              uniquePasswords: uniquePasswords,
            ),

            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget buildRow(IconData icon, Color color, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: Row(
        children: [
          CircleAvatar(
            radius: 20,

            backgroundColor: color.withOpacity(0.15),

            child: Icon(icon, color: color),
          ),

          const SizedBox(width: 15),

          Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),

          Text(
            value,

            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
