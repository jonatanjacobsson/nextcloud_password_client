import 'package:flutter/cupertino.dart';
import 'package:hive_flutter/hive_flutter.dart';

part 'tag_model.g.dart';

@HiveType(typeId: 9)
class TagModel extends ChangeNotifier {
  /// The UUID of the tag
  @HiveField(0)
  String id = '';

  /// User defined label of the tag
  @HiveField(1)
  String label = '';

  /// The color of the tag. Any valid CSSv3 color is accepted.
  @HiveField(2)
  String color = '#ffffff';

  /// UUID of the current revision
  @HiveField(3)
  String revision = '';

  /// Type of the used client side encryption
  @HiveField(4)
  String cseType = '';

  /// UUID of the key used for client side encryption
  @HiveField(5)
  String cseKey = '';

  /// Type of the used server side encryption
  @HiveField(6)
  String sseType = '';

  /// Name of the client which created this revision
  @HiveField(7)
  String client = '';

  /// Hides the tag in list / find actions
  @HiveField(8)
  bool hidden = false;

  /// True if the tag is in the trash
  @HiveField(9)
  bool trashed = false;

  /// True if the user has marked the tag as favorite
  @HiveField(10)
  bool favorite = false;

  /// Unix timestamp when the tag was created
  @HiveField(11)
  int created = 00000000000000;

  /// Unix timestamp when the tag was updated
  @HiveField(12)
  int updated = 00000000000000;

  /// Unix timestamp when the user last edited the tag name or color
  @HiveField(13)
  int edited = 00000000000000;
  TagModel();
}
