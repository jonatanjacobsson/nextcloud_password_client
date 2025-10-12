// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:hive_ce_flutter/hive_flutter.dart';

part 'user_model.g.dart';

@HiveType(typeId: 14)
class UserModel extends ChangeNotifier{
  ///The user ID (login name)
  @HiveField(0)
  String id = '';

  ///The name visible in app
  @HiveField(1)
  String displayName = '';
  
  UserModel();
}