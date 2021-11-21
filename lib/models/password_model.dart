import 'dart:core';

import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nextcloud_password_client/models/password_revision_model.dart';
import 'package:nextcloud_password_client/models/password_share_model.dart';

part 'password_model.g.dart';

@HiveType(typeId: 4)
class PasswordModel extends ChangeNotifier {
  @HiveField(0)

  /// The UUID of the password
  String id = '';
  @HiveField(1)

  /// User defined label of the password
  String label = '';
  @HiveField(2)

  /// Username associated with the password
  String username = '';
  @HiveField(3)

  /// The actual password
  String password = '';
  @HiveField(4)

  ///Url of the website
  String url = '';
  @HiveField(5)

  /// Notes for the password. Can be formatted with Markdown
  String notes = '';
  @HiveField(6)

  /// Custom fields created by the user. (See custom fields)
  String customFields = '';
  @HiveField(7)

  /// Security status level of the password (0 = ok, 1 = user rules violated, 2 = breached)
  int status = 0;
  @HiveField(8)

  /// Specific code for the current security status (GOOD, OUTDATED, DUPLICATE, BREACHED)
  String statusCode = '';
  @HiveField(9)

  /// SHA1 hash of the password
  String hash = '';
  @HiveField(10)

  /// UUID of the current folder of the password
  String folder = '';
  @HiveField(11)

  /// UUID of the current revision
  String revision = '';
  @HiveField(12)

  /// UUID of the share if the password was shared by someone else with the user
  String share = '';
  @HiveField(13)

  /// True if the password is shared with other users
  bool shared = false;
  @HiveField(14)

  /// Type of the used client side encryption
  String cseType = '';
  @HiveField(15)

  /// UUID of the key used for client side encryption
  String cseKey = '';
  @HiveField(16)

  /// Type of the used server side encryption
  String sseType = '';
  @HiveField(17)

  /// Name of the client which created this revision
  String client = '';
  @HiveField(18)

  /// Hides the password in list / find actions
  bool hidden = false;
  @HiveField(19)

  /// True if the password is in the trash
  bool trashed = false;
  @HiveField(20)

  /// True if the user has marked the password as favorite
  bool favorite = false;
  @HiveField(21)

  /// Specifies if the encrypted properties can be changed. Might be false for shared passwords
  bool editable = false;
  @HiveField(22)

  /// Unix timestamp when the user last changed the password
  int edited = 0;
  @HiveField(23)

  /// Unix timestamp when the password was created
  int created = 0;
  @HiveField(24)

  /// Unix timestamp when the password was updated
  int updated = 0;

  ///list of all revisions
  @HiveField(25)
  List<PasswordRevisionModel> revisions = [];

  ///list of all tags
  @HiveField(26)
  List<String> tags = [];

  ///list of all shares
  @HiveField(27)
  List<PasswordShareModel> shares = [];
  PasswordModel();
}
