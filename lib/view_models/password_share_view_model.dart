// Project imports:
import 'package:nextcloud_password_client/models/password_share_model.dart';

class PasswordShareViewModel extends PasswordShareModel {
  PasswordShareModel _passwordShareModel = PasswordShareModel();

  PasswordShareViewModel.fromModel(PasswordShareModel model) {
    _passwordShareModel = model;
    refreshViewModel();
  }
  PasswordShareViewModel();
  PasswordShareModel get passwordShareModel => _passwordShareModel;
  PasswordShareViewModel.fromMap(Map<String, dynamic> share) {
    _passwordShareModel.id = id = share['id'] ?? id;
    _passwordShareModel.expires = expires = share['expires'] ?? expires;
    _passwordShareModel.editable = editable = share['editable'] ?? editable;
    _passwordShareModel.password = password = share['password'] ?? password;
    _passwordShareModel.shareable = shareable = share['shareable'] ?? shareable;
    _passwordShareModel.updatePending =
        updatePending = share['updatePending'] ?? updatePending;
    _passwordShareModel.owner = owner = share['owner'] ?? owner;
    _passwordShareModel.receiver = receiver = share['receiver'] ?? receiver;
    _passwordShareModel.created = created = share['created'] ?? created;
    _passwordShareModel.updated = updated = share['updated'] ?? updated;
  }

  void refreshViewModel() {
    id = _passwordShareModel.id;
    password = _passwordShareModel.password;
    created = _passwordShareModel.created;
    updated = _passwordShareModel.updated;
    expires = _passwordShareModel.expires;
    editable = _passwordShareModel.editable;
    shareable = _passwordShareModel.shareable;
    updatePending = _passwordShareModel.updatePending;
    owner = _passwordShareModel.owner;
    receiver = _passwordShareModel.receiver;
  }

  refreshDataModel() {
    _passwordShareModel.id = id;
    _passwordShareModel.expires = expires;
    _passwordShareModel.editable = editable;
    _passwordShareModel.password = password;
    _passwordShareModel.shareable = shareable;
    _passwordShareModel.updatePending = updatePending;
    _passwordShareModel.owner = owner;
    _passwordShareModel.receiver = receiver;
    _passwordShareModel.created = created;
    _passwordShareModel.updated = updated;
  }
}
