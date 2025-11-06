// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:trina_grid/trina_grid.dart';
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/constants/password_grid_header_constants.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

Map<String, TrinaCell> getPasswordCells(
    BuildContext context, PasswordViewModel passwordViewModel) {
  KeyChain keyChain = context.read<ConfigViewModel>().keyChain;

  Map<String, TrinaCell> cells = {};

  cells[label] = TrinaCell(
      value:
          '${passwordViewModel.favIconString}~${keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.label)}');

  cells[userName] = TrinaCell(
      value: keyChain.decrypt(
          passwordViewModel.cseKey, passwordViewModel.username));

  cells[password] = TrinaCell(
      value: keyChain.decrypt(
          passwordViewModel.cseKey, passwordViewModel.password));

  cells[url] = TrinaCell(
      value: keyChain.decrypt(passwordViewModel.cseKey, passwordViewModel.url));

  cells[shared] = TrinaCell(value: passwordViewModel.shared);

  cells[status] = TrinaCell(value: passwordViewModel.status);

  cells[options] = TrinaCell(value: '');

  return cells;
}
