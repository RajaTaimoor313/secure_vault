import 'package:flutter/material.dart';

class ReusedPasswordAlert
    extends StatelessWidget {

  final List<Map<String, dynamic>>
      reusedPasswords;

  const ReusedPasswordAlert({
    super.key,
    required this.reusedPasswords,
  });

  String buildMessage(
      List<dynamic> sites) {

    if (sites.length == 2) {

      return '${sites[0]} and ${sites[1]} appear to share the same password.';
    }

    if (sites.length == 3) {

      return '${sites[0]}, ${sites[1]} and ${sites[2]} appear to use the same password.';
    }

    return sites.join(
          ', ',
        ) +
        ' appear to share the same password.';
  }

  @override
  Widget build(
      BuildContext context) {

    if (reusedPasswords.isEmpty) {
      return const SizedBox();
    }

    return Container(
      width: double.infinity,
      margin:
          const EdgeInsets.all(
        12,
      ),
      padding:
          const EdgeInsets.all(
        12,
      ),
      decoration: BoxDecoration(
        color:
            Colors.red.shade50,
        borderRadius:
            BorderRadius.circular(
          12,
        ),
        border: Border.all(
          color: Colors.red,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          const Row(
            children: [

              Icon(
                Icons.security,
                color: Colors.red,
              ),

              SizedBox(
                width: 8,
              ),

              Text(
                'Security Alert',
                style: TextStyle(
                  fontWeight:
                      FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 10,
          ),

          Text(
            '${reusedPasswords.length} reused password(s) detected',
          ),

          const SizedBox(
            height: 10,
          ),

          ...reusedPasswords.map(
            (item) {

              final sites =
                  item['sites']
                      as List<dynamic>;

              return Padding(
                padding:
                    const EdgeInsets.only(
                  bottom: 8,
                ),
                child: Tooltip(
                  waitDuration:
                      const Duration(
                    milliseconds: 300,
                  ),
                  message:
                      buildMessage(
                    sites,
                  ),
                  child: Row(
                    children: [

                      const Icon(
                        Icons.info_outline,
                        size: 16,
                      ),

                      const SizedBox(
                        width: 6,
                      ),

                      Text(
                        'Used in ${item["count"]} accounts',
                        style:
                            const TextStyle(
                          decoration:
                              TextDecoration
                                  .underline,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}