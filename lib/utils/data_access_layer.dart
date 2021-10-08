import 'package:hive_flutter/hive_flutter.dart';
import 'package:nextcloud_password_client/constants/persistence_constants.dart';
import 'package:nextcloud_password_client/models/config_model.dart';
import 'package:nextcloud_password_client/models/credentials_model.dart';
import 'package:nextcloud_password_client/models/folder_model.dart';
import 'package:nextcloud_password_client/models/password_model.dart';

class DataAccessLayer {
  static Future<ConfigModel> loadConfig() async {
    Box configBox = await Hive.openBox(persistenceConfigBox);
    return configBox.containsKey(persistenceConfigKey)
        ? configBox.get(persistenceConfigKey)
        : ConfigModel();
  }

  static Future<void> persistConfig(ConfigModel configModel) async {
    Box configBox = await Hive.openBox(persistenceConfigBox);
    configBox.put(persistenceConfigKey, configModel);
  }

  static Future<void> persistFolder(List<FolderModel> folderModels) async {
    Box configBox = await Hive.openBox(persistenceFolderBox);
    configBox.put(persistenceFolderKey, folderModels);
  }

  static Future<List<FolderModel>> loadFolder() async {
    Box configBox = await Hive.openBox(persistenceFolderBox);
    List<FolderModel> models = [];
    if (configBox.containsKey(persistenceFolderKey)) {
      List<dynamic> boxModels = configBox.get(persistenceFolderKey);
      for (var folder in boxModels) {
        models.add(folder as FolderModel);
      }
    }
    return models;
  }

  static Future<void> persistPasswords(
      List<PasswordModel> passwordModels) async {
    Box configBox = await Hive.openBox(persistencePasswordsBox);
    configBox.put(persistencePasswordsKey, passwordModels);
  }

  static Future<List<PasswordModel>> loadPasswords() async {
    Box configBox = await Hive.openBox(persistencePasswordsBox);
    List<PasswordModel> models = [];
    if (configBox.containsKey(persistencePasswordsKey)) {
      List<dynamic> boxModels = configBox.get(persistencePasswordsKey);
      for (var password in boxModels) {
        models.add(password as PasswordModel);
      }
    }
    return models;
  }

  static Future<void> persistCredentials(
      CredentialsModel credentialsModel) async {
    Box configBox = await Hive.openBox(persistenceCredentialBox);
    configBox.put(persistenceCredentialKey, credentialsModel);
  }

  static Future<CredentialsModel> loadCredentials() async {
    Box configBox = await Hive.openBox(persistenceCredentialBox);
    return configBox.containsKey(persistenceCredentialKey)
        ? configBox.get(persistenceCredentialKey)
        : CredentialsModel();
  }
}
