import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/views/widgets/single_elements/general_text_input.dart';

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
      height: 25,
      width: 300,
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
              icon: Icon(
                  _obscureText ? Icons.visibility_off : Icons.visibility_off),
            ),
            true,
            widget.errorText),
      ),
    );
  }
}

class PasswordInputDeco extends GeneralInputDeco {
  final suffixIcon;
  final isDense;
  final errorText;
  const PasswordInputDeco(this.suffixIcon, this.isDense, this.errorText)
      : super('', '', errorText);
}

class PasswordTextField extends GeneralTextField {
  final String obscuringCharacter = '*';
  final bool obscureText;
  final InputDecoration decoration;
  final TextEditingController controller;

  const PasswordTextField(this.controller, this.obscureText, this.decoration)
      : super(controller, decoration);
}
