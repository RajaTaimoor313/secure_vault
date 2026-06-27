import 'package:flutter/material.dart';

class RiskLevelCard extends StatelessWidget {
  final int score;

  const RiskLevelCard({super.key, required this.score});

  String getRiskLevel() {
    if (score >= 80) {
      return "LOW";
    } else if (score >= 50) {
      return "MEDIUM";
    } else {
      return "HIGH";
    }
  }

  Color getColor() {
    if (score >= 80) {
      return Colors.green;
    } else if (score >= 50) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  IconData getIcon() {
    if (score >= 80) {
      return Icons.verified_user;
    } else if (score >= 50) {
      return Icons.warning_amber_rounded;
    } else {
      return Icons.gpp_bad;
    }
  }

  String getDescription() {
    if (score >= 80) {
      return "Your vault is well protected. Keep maintaining strong and unique passwords.";
    } else if (score >= 50) {
      return "Your vault is reasonably secure, but there are a few improvements you should make.";
    } else {
      return "Your vault is at high risk. You should improve your passwords immediately.";
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = getColor();

    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(getIcon(), color: color, size: 32),
            ),

            const SizedBox(width: 18),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Risk Level", style: TextStyle(color: Colors.grey[700])),

                  const SizedBox(height: 4),

                  Text(
                    getRiskLevel(),
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(getDescription(), style: const TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
