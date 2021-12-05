import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

Widget passwordSecurityDetails(
    BuildContext context, PasswordViewModel password) {
  late Text statusText;
  late String sseText;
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
  switch (password.sseType) {
    case 'SSEv1r1':
      sseText = 'SSEv1r1 Simple encryption (Gen. 1)';
      break;
    case 'SSEv1r2':
      sseText = 'SSEv1r2 Simple encryption (Gen. 2)';
      break;
    case 'SSEv2':
      sseText = 'SSEv2 Advanced encryption (SSE V2)';
      break;
    case 'none':
    default:
      sseText = 'No encryption';
      break;
  }
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'security',
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
      Row(
        children: [
          const Text('status'),
          statusText,
        ],
      ),
      Row(
        children: [
          const Text('server encryprion'),
          Text(sseText),
        ],
      ),
      Row(
        children: [
          const Text('client encryption'),
          password.cseType == 'none' ? Text('keine') : Text('libsodium'),
        ],
      ),
      Row(
        children: [
          const Text('sha1'),
          Text(password.hash),
        ],
      ),
    ],
  );
}
