// Flutter imports:
import 'package:flutter/material.dart';

Widget getGeneralTextInput(TextEditingController textController,
    {String? label,
    String? prefix,
    String? error,
    bool? obscure,
    ValueChanged<String>? onChanged}) {
  return TextField(
    controller: textController,
    showCursor: true,
    maxLength: 50,
    decoration: getInputDecoration(label: label, prefix: prefix, error: error),
    onChanged: onChanged,
  );
}

InputDecoration getInputDecoration({
  String? label,
  String? prefix,
  String? error,
  Widget? suffixIcon,
  bool? isDense,
}) {
  return InputDecoration(
    labelText: label,
    prefixText: prefix,
    errorText: error,
    border: const UnderlineInputBorder(),
    isDense: isDense,
    suffixIcon: suffixIcon,
  );
}

class GeneralTextInput extends StatefulWidget {
  final TextEditingController textEditingController;
  final String? labelText;
  final String? prefixText;
  final String? errorText;
  final ValueChanged<String>? onChanged;
  const GeneralTextInput(this.textEditingController,
      {Key? key,
      this.labelText,
      this.prefixText,
      this.errorText,
      this.onChanged})
      : super(key: key);

  @override
  GeneralTextInputState createState() => GeneralTextInputState();
}

class GeneralTextInputState extends State<GeneralTextInput> {
  @override
  Widget build(BuildContext context) {
    return GeneralTextField(
      widget.textEditingController,
      GeneralInputDeco(
          labelText: widget.labelText,
          prefixText: widget.prefixText,
          errorText: widget.errorText),
      onChanged: widget.onChanged,
    );
  }
}

class GeneralInputDeco extends InputDecoration {
  const GeneralInputDeco(
      {isDense = false,
      suffixIcon,
      labelText = '',
      prefixText = '',
      String? errorText})
      : super(
          isDense: isDense,
          suffixIcon: suffixIcon,
          labelText: labelText,
          prefixText: prefixText,
          errorText: errorText,
          border: const UnderlineInputBorder(),
        );
}

class GeneralTextField extends TextField {
  const GeneralTextField(
      TextEditingController controller, InputDecoration decoration,
      {obscureText = false, ValueChanged<String>? onChanged, Key? key})
      : super(
            obscuringCharacter: '*',
            obscureText: obscureText,
            showCursor: true,
            maxLength: 50,
            onChanged: onChanged,
            decoration: decoration,
            controller: controller,
            key: key);
}
