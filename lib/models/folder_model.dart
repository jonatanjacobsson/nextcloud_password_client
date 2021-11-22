import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nextcloud_password_client/models/folder_revision_model.dart';

part 'folder_model.g.dart';

@HiveType(typeId: 3)
class FolderModel extends ChangeNotifier {
  @HiveField(0)

  /// The UUID of the folder
  String id = '';
  @HiveField(1)

  /// User defined label of the folder
  String label = '';
  @HiveField(2)

  /// UUID of the parent folder
  String parent = '';
  @HiveField(3)

  /// UUID of the current revision
  String revision = '';
  @HiveField(4)

  /// Type of the used client side encryption
  String cseType = '';
  @HiveField(5)

  /// UUID of the key used for client side encryption
  String cseKey = '';
  @HiveField(6)

  /// Type of the used server side encryption
  String sseType = '';
  @HiveField(7)

  /// Name of the client which created this revision
  String client = '';
  @HiveField(8)

  /// Hides the folder in list / find actions
  bool hidden = false;
  @HiveField(9)

  /// True if the folder is in the trash
  bool trashed = false;
  @HiveField(10)

  /// True if the user has marked the folder as favorite
  bool favorite = false;
  @HiveField(11)

  /// Unix timestamp when the folder was created
  int created = 0;
  @HiveField(12)

  /// Unix timestamp when the folder was updated
  int updated = 0;
  @HiveField(13)

  /// Unix timestamp when the user last changed the folder name
  int edited = 0;
  @HiveField(14)
  List<FolderRevisionModel> revisions = [];
  FolderModel();
}
