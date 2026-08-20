// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:nextcloud_password_client/l10n/app_localizations.dart';

// Project imports:
import 'package:nextcloud_password_client/utils/password_generator.dart';
import 'package:nextcloud_password_client/widgets/single_elements/label.dart';

class PasswordGeneratorDialog {
  static Future<void> showPasswordGeneratorDialog(
      BuildContext context, TextEditingController targetController) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return _PasswordGeneratorDialogContent(targetController);
      },
    );
  }
}

class _PasswordGeneratorDialogContent extends StatefulWidget {
  final TextEditingController targetController;

  const _PasswordGeneratorDialogContent(this.targetController);

  @override
  State<_PasswordGeneratorDialogContent> createState() =>
      _PasswordGeneratorDialogContentState();
}

class _PasswordGeneratorDialogContentState
    extends State<_PasswordGeneratorDialogContent> {
  final TextEditingController _generatedPasswordController =
      TextEditingController();

  double _length = 20;
  bool _useLowerCase = true;
  bool _useUpperCase = true;
  bool _useNumbers = true;
  bool _useSpecialCharacters = true;
  bool _avoidAmbiguousCharacters = false;

  @override
  void initState() {
    super.initState();
    _generatePassword();
  }

  @override
  void dispose() {
    _generatedPasswordController.dispose();
    super.dispose();
  }

  void _generatePassword() {
    _generatedPasswordController.text = PasswordGenerator.generate(
      length: _length.round(),
      useLowerCase: _useLowerCase,
      useUpperCase: _useUpperCase,
      useNumbers: _useNumbers,
      useSpecialCharacters: _useSpecialCharacters,
      avoidAmbiguousCharacters: _avoidAmbiguousCharacters,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Label(AppLocalizations.of(context)!.passwordGenerator),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 500,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      controller: _generatedPasswordController,
                      readOnly: true,
                      style: const TextStyle(fontFamily: 'monospace'),
                      decoration:
                          const InputDecoration(border: UnderlineInputBorder()),
                    ),
                  ),
                  IconButton(
                    tooltip: AppLocalizations.of(context)!.regeneratePassword,
                    icon: const Icon(Icons.refresh),
                    onPressed: () => setState(_generatePassword),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  Label(AppLocalizations.of(context)!.passwordLength),
                  Expanded(
                    child: Slider(
                      value: _length,
                      min: 4,
                      max: 64,
                      divisions: 60,
                      label: _length.round().toString(),
                      onChanged: (double value) {
                        setState(() {
                          _length = value;
                          _generatePassword();
                        });
                      },
                    ),
                  ),
                  SizedBox(
                    width: 30,
                    child: Text(_length.round().toString()),
                  ),
                ],
              ),
              CheckboxListTile(
                title:
                    Text(AppLocalizations.of(context)!.includeLowerCaseLetters),
                value: _useLowerCase,
                onChanged: (bool? value) {
                  setState(() {
                    _useLowerCase = value ?? true;
                    _generatePassword();
                  });
                },
              ),
              CheckboxListTile(
                title:
                    Text(AppLocalizations.of(context)!.includeUpperCaseLetters),
                value: _useUpperCase,
                onChanged: (bool? value) {
                  setState(() {
                    _useUpperCase = value ?? true;
                    _generatePassword();
                  });
                },
              ),
              CheckboxListTile(
                title: Text(AppLocalizations.of(context)!.includeNumbers),
                value: _useNumbers,
                onChanged: (bool? value) {
                  setState(() {
                    _useNumbers = value ?? true;
                    _generatePassword();
                  });
                },
              ),
              CheckboxListTile(
                title: Text(
                    AppLocalizations.of(context)!.includeSpecialCharacters),
                value: _useSpecialCharacters,
                onChanged: (bool? value) {
                  setState(() {
                    _useSpecialCharacters = value ?? true;
                    _generatePassword();
                  });
                },
              ),
              CheckboxListTile(
                title: Text(
                    AppLocalizations.of(context)!.avoidAmbiguousCharacters),
                value: _avoidAmbiguousCharacters,
                onChanged: (bool? value) {
                  setState(() {
                    _avoidAmbiguousCharacters = value ?? false;
                    _generatePassword();
                  });
                },
              ),
            ],
          ),
        ),
      ),
      actions: <Widget>[
        TextButton(
          child: Text(AppLocalizations.of(context)!.cancel),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        TextButton(
          child: Text(AppLocalizations.of(context)!.usePassword),
          onPressed: () {
            widget.targetController.text = _generatedPasswordController.text;
            Navigator.of(context).pop();
          },
        ),
      ],
    );
  }
}
