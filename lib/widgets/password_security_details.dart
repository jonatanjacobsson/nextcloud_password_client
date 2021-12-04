import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

Widget passwordSecurityDetails(
    BuildContext context, PasswordViewModel password) {
  late Text statusText;
  switch (password.statusCode) {
    case 'BREACHED':
      statusText = const Text(
        'Kompromittiert',
        style: TextStyle(color: Colors.red),
      );
      break;
    case 'OUTDATED':
      statusText = const Text(
        'unsicher (Abgelaufen)',
        style: TextStyle(color: Colors.amber),
      );
      break;
    case 'DUPLICATE':
      statusText = const Text(
        'unsicher (Duplikat)',
        style: TextStyle(color: Colors.amber),
      );
      break;
    case 'GOOD':

    default:
      statusText = const Text(
        'sicher',
        style: TextStyle(color: Colors.green),
      );
      break;
  }
  return Column(
    children: [
      const Text('security'),
      Column(
        children: [
          Row(
            children: [
              const Text('status'),
              statusText,
            ],
          ),
          Row(
            children: [
              const Text('sha1'),
              Text(password.hash),
            ],
          ),
        ],
      ),
    ],
  );
}
