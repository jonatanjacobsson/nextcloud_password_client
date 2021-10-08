import 'dart:core';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
part 'password_model.g.dart';
@HiveType(typeId: 4)
class PasswordModel extends ChangeNotifier {
  @HiveField(0)
  String id = '';
  @HiveField(1)
  String label = '';
  @HiveField(2)
  String username = '';
  @HiveField(3)
  String password = '';
  @HiveField(4)
  String url = '';
  @HiveField(5)
  String notes = '';
  @HiveField(6)
  String customFields = '';
  @HiveField(7)
  int status = 0;
  @HiveField(8)
  String statusCode = '';
  @HiveField(9)
  String hash = '';
  @HiveField(10)
  String folder = '';
  @HiveField(11)
  String revision = '';
  @HiveField(12)
  String share = '';
  @HiveField(13)
  bool shared = false;
  @HiveField(14)
  String cseType = '';
  @HiveField(15)
  String cseKey = '';
  @HiveField(16)
  String sseType = '';
  @HiveField(17)
  String client = '';
  @HiveField(18)
  bool hidden = false;
  @HiveField(19)
  bool trashed = false;
  @HiveField(20)
  bool favorite = false;
  @HiveField(21)
  bool editable = false;
  @HiveField(22)
  int edited = 0;
  @HiveField(23)
  int created = 0;
  @HiveField(24)
  int updated = 0;

  PasswordModel();
}
