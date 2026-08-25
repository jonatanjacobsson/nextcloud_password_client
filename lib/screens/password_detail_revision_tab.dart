// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:provider/provider.dart';

// Project imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';
import 'package:nextcloud_password_client/themes/nc_design.dart';
import 'package:nextcloud_password_client/utils/key_chain.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';
import 'package:nextcloud_password_client/widgets/dialogs/confirm_password_revision_dialog.dart';
import 'package:nextcloud_password_client/widgets/dialogs/password_revision_dialog.dart';
import 'package:nextcloud_password_client/widgets/formatted_date.dart';

Widget getPasswordRevisionTab(
    BuildContext context, PasswordViewModel password) {
  return PasswordRevisionTab(password: password);
}

class PasswordRevisionTab extends StatefulWidget {
  final PasswordViewModel password;

  const PasswordRevisionTab({super.key, required this.password});

  @override
  State<PasswordRevisionTab> createState() => _PasswordRevisionTabState();
}

class _PasswordRevisionTabState extends State<PasswordRevisionTab> {
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _ensureRevisions();
  }

  @override
  void didUpdateWidget(PasswordRevisionTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.password.id != widget.password.id) {
      _ensureRevisions();
    }
  }

  Future<void> _ensureRevisions() async {
    if (widget.password.revisionViewModels.isNotEmpty) {
      return;
    }

    setState(() => _loading = true);
    await widget.password.loadRevisions();
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    KeyChain keyChain = context.read<ConfigViewModel>().keyChain;
    NcColors ncColors = context.ncColors;
    PasswordViewModel password = widget.password;

    if (_loading && password.revisionViewModels.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      padding: const EdgeInsets.all(NcDimens.baseline * 3),
      itemCount: password.revisionViewModels.length,
      itemBuilder: (BuildContext context, int index) {
        PasswordViewModel passwordRevisionMViewModel =
            password.revisionViewModels.elementAt(index);

        String date = formattedDate(
            passwordRevisionMViewModel.created.toString().toString());

        return ListTile(
          onTap: () async {
            await PasswordRevisionDialog.showPasswordRevisionDialog(
                context, passwordRevisionMViewModel);
          },
          contentPadding:
              const EdgeInsets.symmetric(horizontal: NcDimens.baseline * 2),
          title: Text(
            keyChain.decrypt(
              passwordRevisionMViewModel.cseKey,
              passwordRevisionMViewModel.label,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: NcDimens.fontSize,
              color: ncColors.mainText,
            ),
          ),
          subtitle: Text(
            date,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: NcDimens.fontSizeSmall,
              color: ncColors.textMaxcontrast,
            ),
          ),
          trailing: IconButton(
            icon: const Icon(Icons.restore),
            tooltip: AppLocalizations.of(context)!.restore,
            iconSize: 20,
            onPressed: () =>
                ConfirmPasswordrevisionDialog.showConfirmPasswordrevisionDialog(
                    context, passwordRevisionMViewModel.id),
          ),
          leading: const Icon(Icons.history),
        );
      },
    );
  }
}
