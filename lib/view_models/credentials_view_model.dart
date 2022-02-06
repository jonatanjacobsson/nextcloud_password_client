// Project imports:
import 'package:nextcloud_password_client/interfaces/view_model_interface.dart';
import 'package:nextcloud_password_client/models/credentials_model.dart';
import 'package:nextcloud_password_client/utils/data_access_layer.dart';

class CredentialsViewModel extends CredentialsModel
    implements ViewModelInterface {
  CredentialsModel credentialsModel = CredentialsModel();
  late DataAccessLayer dataAccessLayer;
  CredentialsViewModel();
  @override
  Future<void> initialize() async {
    loadModel();
    refreshViewModel();
  }

  CredentialsModel get configModel => credentialsModel;
  @override
  void refreshDataModel() {
    credentialsModel.userName = userName;
    credentialsModel.password = password;
    credentialsModel.masterPassword = masterPassword;
    credentialsModel.clientPassword = clientPassword;
  }

  @override
  void refreshViewModel() {
    userName = credentialsModel.userName;
    password = credentialsModel.password;
    masterPassword = credentialsModel.masterPassword;
    clientPassword = credentialsModel.clientPassword;
  }

  @override
  void persistModel([bool firstBool = false, bool secondBool = false]) {
    refreshDataModel();
    if (!firstBool) {
      credentialsModel.userName = '';
      credentialsModel.password = '';
    }
    if (!secondBool) {
      credentialsModel.masterPassword = '';
    }
    dataAccessLayer.persistCredentials(credentialsModel);
  }

  @override
  void loadModel() {
    credentialsModel = dataAccessLayer.loadCredentials()!;
  }

  @override
  void handleLogout() {
    credentialsModel = CredentialsModel();
    refreshViewModel();
  }
}
