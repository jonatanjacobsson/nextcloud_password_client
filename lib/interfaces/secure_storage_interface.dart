// Dart imports:

// Package imports:

// Project imports:
import 'package:nextcloud_password_client/models/config_model.dart';
import 'package:nextcloud_password_client/models/credentials_model.dart';
import 'package:nextcloud_password_client/models/folder_model.dart';
import 'package:nextcloud_password_client/models/password_model.dart';
import 'package:nextcloud_password_client/models/server_config_model.dart';
import 'package:nextcloud_password_client/models/tag_model.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';

abstract class DataAccessInterface {
  Future<void> openBoxes();

  ConfigModel? loadConfig();

  void persistConfig(ConfigModel configModel);
  void persistServerConfig(ServerConfigModel serverConfigModel);

  ServerConfigModel? loadServerConfig();

  ViewState? loadViewState();

  void persistViewState(ViewState viewState);

  void persistFolder(List<FolderModel> folderModels);

  List<FolderModel> loadFolder();

  void persistPasswords(List<PasswordModel> passwordModels);

  void savePassword(PasswordModel password);

  List<PasswordModel> loadPasswords();

  void persistCredentials(CredentialsModel credentialsModel);

  CredentialsModel? loadCredentials();

  void persistTags(List<TagModel> tagModels);

  List<TagModel> loadTags();

  void closeBoxes();

  void deleteConfig();

  void deleteCredentials();

  void deleteViewState();

  void deletePasswords();

  void deleteFolder();

  Future<void> handleLogout();

  void deleteBoxes();
}
