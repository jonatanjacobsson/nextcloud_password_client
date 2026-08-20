// Flutter imports:

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nextcloud_password_client/controller/textfield_controller.dart';

import 'package:nextcloud_password_client/l10n/app_localizations.dart';

// Project imports:
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/view_models/password_share_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/view_models/user_list_view_model.dart';
import 'package:nextcloud_password_client/view_models/user_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogs/confirm_share_with_user_dialog.dart';
import 'package:nextcloud_password_client/widgets/dialogs/delete_share_with_user_dialog.dart';
import 'package:provider/provider.dart';

class UserSearchTextField extends StatefulWidget {
  final PasswordViewModel password;
  const UserSearchTextField({super.key, required this.password});
  @override
  State<UserSearchTextField> createState() => _UserSearchTextField();
}

class _UserSearchTextField extends State<UserSearchTextField> {
  bool userNotFoundError = false;
  final TextEditingController _userSearchController =
      TextFieldController.searchUserTextController;
  final FocusNode _focusNode = FocusNode();
  @override
  Widget build(BuildContext context) {
    return KeyboardListener(
      focusNode: FocusNode(),
      onKeyEvent: (keyEvent) {
        if (keyEvent is KeyDownEvent &&
            keyEvent.physicalKey == PhysicalKeyboardKey.enter) {
          List<UserViewModel> userList = context
              .read<UserListViewModel>()
              .searchUser(TextFieldController.searchUserTextController.text);
          if (userList.length == 1) {
            userNotFoundError == false;
            shareWithUser(context, widget.password, userList.first.id);
          } else {
            userNotFoundError = true;
          }
          setState(() {});
        }
      },
      child: TypeAheadField<UserViewModel>(
        focusNode: _focusNode,
        controller: _userSearchController,
        suggestionsCallback: (search) =>
            context.read<UserListViewModel>().searchUser(search),
        builder: (context, controller, focusNode) {
          return TextField(
            controller: controller,
            focusNode: focusNode,
            autofocus: true,
            onChanged: (text) {
              userNotFoundError = false;
              setState(() {});
            },
            decoration: InputDecoration(
              labelText: AppLocalizations.of(context)!.searchUser,
              errorText: userNotFoundError
                  ? AppLocalizations.of(context)!.searchUserInShareNotUnique
                  : null,
            ),
          );
        },
        itemBuilder: (context, user) {
          return ListTile(
            title: Text(user.id),
            subtitle: Text(user.displayName),
          );
        },
        onSelected: (user) {
          shareWithUser(context, widget.password, user.id);
          setState(() {});
        },
      ),
    );
  }
}

Widget getPasswordShareTab(BuildContext context, PasswordViewModel password) {
  String owner = '';

  NcColors ncColors = context.ncColors;

  if (password.passwordShareView.owner.toString().isNotEmpty) {
    owner = password.passwordShareView.owner['name'];
  }

  return Padding(
    padding: const EdgeInsets.all(NcDimens.baseline * 3),
    child: Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        owner.toString().isNotEmpty
            ? Padding(
                padding: const EdgeInsets.only(bottom: NcDimens.baseline * 2),
                child: Text(
                  '${password.passwordShareView.owner['name']} ${AppLocalizations.of(context)!.passwordSharedWithYou}',
                  softWrap: true,
                  style: TextStyle(
                    fontSize: NcDimens.fontSizeSmall,
                    color: ncColors.textMaxcontrast,
                  ),
                ),
              )
            : const SizedBox.shrink(),
        UserSearchTextField(password: password),
        const SizedBox(height: NcDimens.baseline * 2),
        Expanded(
          child: ListView.builder(
            itemCount: password.shareViewModels.length,
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              PasswordShareViewModel passwordShareViewModel =
                  password.shareViewModels.elementAt(index);

              String date = passwordShareViewModel.expires == 000000000000000
                  ? "not set"
                  : DateTime.fromMillisecondsSinceEpoch(
                      passwordShareViewModel.expires * 1000,
                    ).toLocal().toString();
              return Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: NcDimens.baseline),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(
                      child: Text(
                        passwordShareViewModel.receiver['name'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: NcDimens.fontSize,
                          color: ncColors.mainText,
                        ),
                      ),
                    ),
                    _shareActionButton(
                      onPressed: () {
                        passwordShareViewModel.updateEditable();
                      },
                      icon: Icon(
                        Icons.create_rounded,
                        color: passwordShareViewModel.editable
                            ? ncColors.success
                            : ncColors.error,
                      ),
                      tooltip: passwordShareViewModel.editable
                          ? AppLocalizations.of(
                              context,
                            )!
                              .passwordShareDenyEditing
                          : AppLocalizations.of(
                              context,
                            )!
                              .passwordShareAllowEditing,
                    ),
                    _shareActionButton(
                      onPressed: () {
                        passwordShareViewModel.updateShareable();
                      },
                      icon: Icon(
                        Icons.share,
                        color: passwordShareViewModel.shareable
                            ? ncColors.success
                            : ncColors.error,
                      ),
                      tooltip: passwordShareViewModel.editable
                          ? AppLocalizations.of(
                              context,
                            )!
                              .passwordShareDenySharing
                          : AppLocalizations.of(
                              context,
                            )!
                              .passwordShareAllowSharing,
                    ),
                    _shareActionButton(
                      onPressed: () async {
                        bool expirationDateNotSet =
                            passwordShareViewModel.expires == 000000000000000;
                        DateTime expirationDate = expirationDateNotSet
                            ? DateTime.now().toLocal()
                            : DateTime.fromMillisecondsSinceEpoch(
                                passwordShareViewModel.expires * 1000,
                              );
                        DateTime? pickedDate = await showDatePicker(
                          context: context,
                          firstDate: expirationDate,
                          lastDate: DateTime(9999, 12, 31),
                          initialDate: expirationDate,
                        );

                        passwordShareViewModel.expires =
                            (pickedDate!.millisecondsSinceEpoch / 1000).toInt();
                        passwordShareViewModel.updateExpiration();
                      },
                      icon: Icon(
                        Icons.calendar_today,
                        color: passwordShareViewModel.expires == 000000000000000
                            ? ncColors.error
                            : ncColors.success,
                      ),
                      tooltip: "${AppLocalizations.of(
                        context,
                      )!.passwordShareExpiration}($date)",
                    ),
                    _shareActionButton(
                      onPressed: () {
                        DeleteShareWithUserDialog.showDeleteShareWithUserDialog(
                          context,
                          passwordShareViewModel,
                        );
                      },
                      icon: const Icon(Icons.delete_outline),
                      tooltip: AppLocalizations.of(
                        context,
                      )!
                          .deletePasswordShare,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}

Widget _shareActionButton({
  required VoidCallback onPressed,
  required Widget icon,
  required String tooltip,
}) {
  return IconButton(
    onPressed: onPressed,
    icon: icon,
    tooltip: tooltip,
    iconSize: 18,
    padding: EdgeInsets.zero,
    constraints: const BoxConstraints.tightFor(width: 28, height: 28),
  );
}

void shareWithUser(
    BuildContext context, PasswordViewModel password, String userID) {
  ConfirmShareWithUserDialog.showConfirmShareWithUserDialog(
    context,
    password,
    userID,
  );
}
