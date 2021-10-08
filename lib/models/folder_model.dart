import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
part 'folder_model.g.dart';
@HiveType(typeId: 3)
class FolderModel extends ChangeNotifier {
  @HiveField(0)
  String id = '';
  @HiveField(1)
  String label = '';
  @HiveField(2)
  String parent = '';
  @HiveField(3)
  String revision = '';
  @HiveField(4)
  String cseType = '';
  @HiveField(5)
  String cseKey = '';
  @HiveField(6)
  String sseType = '';
  @HiveField(7)
  String client = '';
  @HiveField(8)
  bool hidden = false;
  @HiveField(9)
  bool trashed = false;
  @HiveField(10)
  bool favorite = false;
  @HiveField(11)
  int created = 0;
  @HiveField(12)
  int updated = 0;
  @HiveField(13)
  int edited = 0;

  FolderModel();
}
