// Project imports:
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/models/password_share_model.dart';
import 'package:nextcloud_password_client/provider/nextcloud_share_provider.dart';
import 'package:nextcloud_password_client/provider/nextcloud_user_provider.dart';
import 'package:nextcloud_password_client/view_models/password_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

class PasswordShareViewModel extends PasswordShareModel {
  PasswordShareModel _passwordShareModel = PasswordShareModel();

  PasswordShareViewModel.fromModel(PasswordShareModel model) {
    _passwordShareModel = PasswordShareModel();
    refreshModel(fromModel: model, toModel: _passwordShareModel);
    refreshModel(fromModel: model, toModel: this);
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

  void refreshModel(
      {required PasswordShareModel fromModel,
      required PasswordShareModel toModel}) {
    toModel.id = fromModel.id;
    toModel.password = fromModel.password;
    toModel.created = fromModel.created;
    toModel.updated = fromModel.updated;
    toModel.expires = fromModel.expires;
    toModel.editable = fromModel.editable;
    toModel.shareable = fromModel.shareable;
    toModel.updatePending = fromModel.updatePending;
    toModel.owner = fromModel.owner;
    toModel.receiver = fromModel.receiver;

    notifyListeners();
  }

  void refreshViewModel(PasswordShareModel passwordShare){
    refreshModel(fromModel: passwordShareModel, toModel: this);
  }

  void refreshDataModel(){
    refreshModel(fromModel: this, toModel: _passwordShareModel);
  }

  Future<void> updateEditable() async {
    Map<String,dynamic> body = getBodyForShareUpdate();
    body['editable'] = !editable;
    NextcloudShareProvider.updateShare(jsonEncode(body));
    refreshDataModel();
  }

  Future<void> updateShareable() async {
    Map<String,dynamic> body = getBodyForShareUpdate();
    body['shareable'] = !shareable;
    NextcloudShareProvider.updateShare(jsonEncode(body));
    refreshDataModel();
    }

  Future<void> updateExpiration() async {
    Map<String,dynamic> body = getBodyForShareUpdate();
    body['expires'] = expires;
    NextcloudShareProvider.updateShare(jsonEncode(body));
    refreshDataModel();
  }

  Future<void> deleteShare() async {
    NextcloudShareProvider.deleteShare(jsonEncode({'id': id}));
  }

  void createShare(BuildContext context, PasswordViewModel password) async{
    PasswordShareViewModel newShare =
      await NextcloudUserProvider.shareWithuser(getBodyForShareCreation());

      if (newShare.id.isNotEmpty) {
        password.shareViewModels.removeWhere((oldShare) => oldShare.id == id);
        password.shares.removeWhere((oldShare) => oldShare.id == id);
        refreshModel(fromModel: newShare, toModel: this);
        refreshDataModel();
        password.shareViewModels.add(this);
        password.shares.add(passwordShareModel);  
        notifyListeners();
    } else {
      showToast(
          AppLocalizations.of(context)!.passwordRemoteUpdateError +
              AppLocalizations.of(context)!.localChangesOverwriteHint,
          duration: const Duration(seconds: 5),
          context: context);
    }
         
}

String getBodyForShareCreation() {
    return jsonEncode({
      'password':password, 
      'receiver':receiver
      });
  }

Map<String,dynamic> getBodyForShareUpdate() {
    return {
      'id':id,
      'password':password, 
      'receiver':receiver,
      'shareable':shareable,
      'editable':editable,
      'expires':expires
      };
  }
}