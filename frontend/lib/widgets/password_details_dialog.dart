import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PasswordDetailsDialog
    extends StatefulWidget {

  final Map item;

  const PasswordDetailsDialog({
    super.key,
    required this.item,
  });

  @override
  State<PasswordDetailsDialog>
      createState() =>
          _PasswordDetailsDialogState();
}

class _PasswordDetailsDialogState
    extends State<PasswordDetailsDialog> {

  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {

    return AlertDialog(
      title: Text(
        widget.item['site_name'],
      ),

      content: Column(
        mainAxisSize:
            MainAxisSize.min,
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Text(
            'Username: ${widget.item['username']}',
          ),

          const SizedBox(
            height: 10,
          ),

          Text(
            'Email: ${widget.item['email']}',
          ),

          const SizedBox(
            height: 10,
          ),

          Text(
            'Category: ${widget.item['category']}',
          ),

          const SizedBox(
            height: 15,
          ),

          Row(
            children: [

              Expanded(
                child: Text(
                  hidePassword
                      ? '••••••••••'
                      : widget.item[
                          'password'],
                ),
              ),

              IconButton(
                onPressed: () {

                  setState(() {

                    hidePassword =
                        !hidePassword;
                  });
                },
                icon: Icon(
                  hidePassword
                      ? Icons.visibility
                      : Icons
                          .visibility_off,
                ),
              )
            ],
          )
        ],
      ),

      actions: [

        TextButton(
          onPressed: () async {

            await Clipboard.setData(
              ClipboardData(
                text: widget.item[
                    'password'],
              ),
            );

            if (!context.mounted) {
              return;
            }

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(
              const SnackBar(
                content: Text(
                  'Password Copied',
                ),
              ),
            );

            Navigator.pop(
              context,
            );
          },
          child: const Text(
            'COPY',
          ),
        ),

        TextButton(
          onPressed: () {

            Navigator.pop(
              context,
            );
          },
          child: const Text(
            'CLOSE',
          ),
        )
      ],
    );
  }
}