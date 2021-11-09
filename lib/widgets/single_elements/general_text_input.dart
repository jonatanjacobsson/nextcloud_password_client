import 'package:flutter/material.dart';

class GeneralTextInput extends StatefulWidget {
  final TextEditingController textEditingController;
  final labelText;
  final prefixText;
  final String? errorText;

  const GeneralTextInput(this.textEditingController, this.labelText,
      this.prefixText, this.errorText);

  @override
  GeneralTextInputState createState() => GeneralTextInputState();
}

class GeneralTextInputState extends State<GeneralTextInput> {
  @override
  Widget build(BuildContext context) {
    return GeneralTextField(
      widget.textEditingController,
      GeneralInputDeco(widget.labelText, widget.prefixText, widget.errorText),
    );
  }
}

class GeneralInputDeco extends InputDecoration {
  const GeneralInputDeco(
      String? labelText, String prefixText, String? errorText)
      : super(
          labelText: labelText,
          prefixText: prefixText,
          errorText: errorText,
          border: const UnderlineInputBorder(),
        );
}

class GeneralTextField extends TextField {
  const GeneralTextField(
      TextEditingController controller, InputDecoration decoration, {Key? key})
      : super(
            showCursor: true,
            maxLength: 50,
            decoration: decoration,
            controller: controller,
            key: key);
}
