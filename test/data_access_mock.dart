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
  void closeBoxes() {
    // TODO: implement closeBoxes
  }

  @override
  void deleteBoxes() {
    // TODO: implement deleteBoxes
  }

  @override
  void deleteConfig() {
    // TODO: implement deleteConfig
  }

  @override
  void deleteCredentials() {
    // TODO: implement deleteCredentials
  }

  @override
  void deleteFolder() {
    // TODO: implement deleteFolder
  }

  @override
  void deletePasswords() {
    // TODO: implement deletePasswords
  }

  @override
  void deleteViewState() {
    // TODO: implement deleteViewState
  }

  @override
  Future<void> handleLogout() {
    // TODO: implement handleLogout
    throw UnimplementedError();
  }

  @override
  ConfigModel? loadConfig() {
    // TODO: implement loadConfig
    throw UnimplementedError();
  }

  @override
  CredentialsModel? loadCredentials() {
    // TODO: implement loadCredentials
    throw UnimplementedError();
  }

  @override
  List<FolderModel> loadFolder() {
    // TODO: implement loadFolder
    throw UnimplementedError();
  }

  @override
  List<PasswordModel> loadPasswords() {
    // TODO: implement loadPasswords
    throw UnimplementedError();
  }

  @override
  ServerConfigModel? loadServerConfig() {
    // TODO: implement loadServerConfig
    throw UnimplementedError();
  }

  @override
  List<TagModel> loadTags() {
    // TODO: implement loadTags
    throw UnimplementedError();
  }

  @override
  ViewState? loadViewState() {
    // TODO: implement loadViewState
    throw UnimplementedError();
  }

  @override
  Future<void> openBoxes() {
    // TODO: implement openBoxes
    throw UnimplementedError();
  }

  @override
  void persistConfig(ConfigModel configModel) {
    // TODO: implement persistConfig
  }

  @override
  void persistCredentials(CredentialsModel credentialsModel) {
    // TODO: implement persistCredentials
  }

  @override
  void persistFolder(List<FolderModel> folderModels) {
    // TODO: implement persistFolder
  }

  @override
  void persistPasswords(List<PasswordModel> passwordModels) {
    // TODO: implement persistPasswords
  }

  @override
  void persistServerConfig(ServerConfigModel serverConfigModel) {
    // TODO: implement persistServerConfig
  }

  @override
  void persistTags(List<TagModel> tagModels) {
    // TODO: implement persistTags
  }

  @override
  void persistViewState(ViewState viewState) {
    // TODO: implement persistViewState
  }

  @override
  void savePassword(PasswordModel password) {
    // TODO: implement savePassword
  }
}
