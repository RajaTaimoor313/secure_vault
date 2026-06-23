import 'package:flutter/material.dart';

class SecurityScoreCard
    extends StatelessWidget {

  final int score;

  final int weakPasswords;

  final int reusedPasswords;

  final int strongPasswords;

  final int uniquePasswords;

  const SecurityScoreCard({
    super.key,
    required this.score,
    required this.weakPasswords,
    required this.reusedPasswords,
    required this.strongPasswords,
    required this.uniquePasswords,
  });

  String getSecurityLabel() {

    if (score < 40) {
      return 'Critical';
    }

    if (score < 60) {
      return 'Poor';
    }

    if (score < 80) {
      return 'Fair';
    }

    return 'Good';
  }

  Color getSecurityColor() {

    if (score < 40) {
      return Colors.red;
    }

    if (score < 60) {
      return Colors.orange;
    }

    if (score < 80) {
      return Colors.amber;
    }

    return Colors.green;
  }

  @override
  Widget build(
      BuildContext context) {

    return Container(
      width: double.infinity,
      margin:
          const EdgeInsets.all(12),
      padding:
          const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius:
            BorderRadius.circular(
          12,
        ),
        color:
            getSecurityColor()
                .withAlpha(20),
        border: Border.all(
          color:
              getSecurityColor(),
        ),
      ),
      child: Column(
        children: [

          const Text(
            'Security Score',
            style: TextStyle(
              fontSize: 18,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Text(
            '$score / 100',
            style: TextStyle(
              fontSize: 32,
              fontWeight:
                  FontWeight.bold,
              color:
                  getSecurityColor(),
            ),
          ),

          const SizedBox(
            height: 6,
          ),

          Text(
            getSecurityLabel(),
            style: TextStyle(
              color:
                  getSecurityColor(),
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const Divider(
            height: 30,
          ),

          Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
            children: [

              const Text(
                'Unique Passwords',
              ),

              Text(
                uniquePasswords
                    .toString(),
              ),
            ],
          ),

          Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
            children: [

              const Text(
                'Strong Passwords',
              ),

              Text(
                strongPasswords
                    .toString(),
              ),
            ],
          ),

          Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
            children: [

              const Text(
                'Weak Passwords',
              ),

              Text(
                weakPasswords
                    .toString(),
              ),
            ],
          ),

          Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,
            children: [

              const Text(
                'Reused Passwords',
              ),

              Text(
                reusedPasswords
                    .toString(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}