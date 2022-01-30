// Project imports:
import 'package:nextcloud_password_client/interfaces/secure_storage_interface.dart';
import 'package:nextcloud_password_client/models/config_model.dart';
import 'package:nextcloud_password_client/models/credentials_model.dart';
import 'package:nextcloud_password_client/models/folder_model.dart';
import 'package:nextcloud_password_client/models/password_model.dart';
import 'package:nextcloud_password_client/models/server_config_model.dart';
import 'package:nextcloud_password_client/models/tag_model.dart';
import 'package:nextcloud_password_client/utils/view_state.dart';

class DataAccessMock implements DataAccessInterface {
  @override
  void closeBoxes() {}

  @override
  void deleteBoxes() {}

  @override
  void deleteConfig() {}

  @override
  void deleteCredentials() {}

  @override
  void deleteFolder() {}

  @override
  void deletePasswords() {}

  @override
  void deleteViewState() {}

  @override
  Future<void> handleLogout() async {}

  @override
  ConfigModel? loadConfig() {}

  @override
  CredentialsModel? loadCredentials() {}

  @override
  List<FolderModel> loadFolder() {
    return [];
  }

  @override
  List<PasswordModel> loadPasswords() {
    return [];
  }

  @override
  ServerConfigModel? loadServerConfig() {}

  @override
  List<TagModel> loadTags() {
    return [];
  }

  @override
  ViewState? loadViewState() {}

  @override
  Future<void> openBoxes() async {}

  @override
  void persistConfig(ConfigModel configModel) {}

  @override
  void persistCredentials(CredentialsModel credentialsModel) {}

  @override
  void persistFolder(List<FolderModel> folderModels) {}

  @override
  void persistPasswords(List<PasswordModel> passwordModels) {}

  @override
  void persistServerConfig(ServerConfigModel serverConfigModel) {}

  @override
  void persistTags(List<TagModel> tagModels) {}

  @override
  void persistViewState(ViewState viewState) {}

  @override
  void savePassword(PasswordModel password) {}
}
