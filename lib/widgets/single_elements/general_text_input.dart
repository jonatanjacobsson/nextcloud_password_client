// Flutter imports:
import 'package:flutter/material.dart';

class GeneralTextInput extends StatefulWidget {
  final TextEditingController textEditingController;
  final String? labelText;
  final String? prefixText;
  final String? errorText;
  final VoidCallback? onEditingCompleted;
  const GeneralTextInput(this.textEditingController,
      {this.labelText,
      this.prefixText,
      this.errorText,
      this.onEditingCompleted,
      Key? key});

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
      onEditingComplete: widget.onEditingCompleted,
    );
  }
}

class GeneralInputDeco extends InputDecoration {
  const GeneralInputDeco({labelText = '', prefixText = '', errorText = ''})
      : super(
          labelText: labelText,
          prefixText: prefixText,
          errorText: errorText,
          border: const UnderlineInputBorder(),
        );
}

class GeneralTextField extends TextField {
  const GeneralTextField(
      TextEditingController controller, InputDecoration decoration,
      {VoidCallback? onEditingComplete, Key? key})
      : super(
            showCursor: true,
            maxLength: 50,
            onEditingComplete: onEditingComplete,
            decoration: decoration,
            controller: controller,
            key: key);
}
