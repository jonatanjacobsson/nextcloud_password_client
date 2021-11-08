import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/constants/styled_fonts.dart';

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
    return SizedBox(
      width: 300,
      height: 50,
      child: GeneralTextField(
        widget.textEditingController,
        GeneralInputDeco(widget.labelText, widget.prefixText, widget.errorText),
      ),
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
            hintStyle: blackFont,
            floatingLabelBehavior: FloatingLabelBehavior.auto,
            border: const UnderlineInputBorder(),
            fillColor: Colors.black,
            counterStyle: whiteFont,
            labelStyle: const TextStyle(color: Colors.white, fontSize: 15),
            prefixStyle: whiteFont);
}

class GeneralTextField extends TextField {
  const GeneralTextField(
      TextEditingController controller, InputDecoration decoration, {Key? key})
      : super(
            enableSuggestions: false,
            showCursor: true,
            autocorrect: false,
            style: whiteFont,
            maxLength: 50,
            decoration: decoration,
            controller: controller,
            key: key);
}
