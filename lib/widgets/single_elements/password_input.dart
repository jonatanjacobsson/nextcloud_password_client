import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/widgets/single_elements/general_text_input.dart';

class PasswordText extends GeneralTextInput {
  const PasswordText(textEditingController, labelText, errorText)
      : super(textEditingController, labelText, '', errorText);

  @override
  _PasswordTextFieldState createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends GeneralTextInputState {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 50,
      child: PasswordTextField(
        widget.textEditingController,
        _obscureText,
        PasswordInputDeco(
            IconButton(
              onPressed: () {
                _obscureText = !_obscureText;
                setState(
                  () {},
                );
              },
              icon:
                  Icon(_obscureText ? Icons.visibility : Icons.visibility_off),
            ),
            true,
            widget.errorText,
            widget.labelText),
      ),
    );
  }
}

class PasswordInputDeco extends GeneralInputDeco {
  final suffixIcon;
  final isDense;
  final errorText;
  final labelText;
  const PasswordInputDeco(
      this.suffixIcon, this.isDense, this.errorText, this.labelText)
      : super(labelText, '', errorText);
}

class PasswordTextField extends GeneralTextField {
  final String obscuringCharacter = '*';
  final bool obscureText;
  final InputDecoration decoration;
  final TextEditingController controller;

  const PasswordTextField(this.controller, this.obscureText, this.decoration)
      : super(controller, decoration);
}
