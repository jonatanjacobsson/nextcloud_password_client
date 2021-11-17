import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/enums/themes.dart';
import 'package:nextcloud_password_client/view_models/config_view_model.dart';
import 'package:provider/provider.dart';

class ThemesDropDown extends StatefulWidget {
  const ThemesDropDown({Key? key}) : super(key: key);

  @override
  _ThemesDropDownState createState() => _ThemesDropDownState();
}

class _ThemesDropDownState extends State<ThemesDropDown> {
  Themes selectedTheme = Themes.nextcloud;
  @override
  Widget build(BuildContext context) {
    selectedTheme = context.read<ConfigViewModel>().selectedTheme;
    return DropdownButton(
        value: selectedTheme,
        items: const [
          DropdownMenuItem(
            child: Text("Dark"),
            value: Themes.dark,
          ),
          DropdownMenuItem(
            child: Text("Light"),
            value: Themes.light,
          ),
          DropdownMenuItem(
            child: Text("Nextcloud"),
            value: Themes.nextcloud,
          ),
          /*DropdownMenuItem(
            child: Text("System"),
            value: Themes.system,
          ),*/
          DropdownMenuItem(
            child: Text("Custom"),
            value: Themes.custom,
          ),
        ],
        onChanged: (value) {
          setState(() {
            selectedTheme = value as Themes;
            context.read<ConfigViewModel>().selectedTheme = selectedTheme;
          });
        });
  }
}
