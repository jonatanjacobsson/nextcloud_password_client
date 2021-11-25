import 'package:flutter/material.dart';
import 'package:nextcloud_password_client/view_models/password_view_model.dart';

class FavoriteIcon extends StatefulWidget {
  bool favorite = false;
  late PasswordViewModel passwordViewModel;
  FavoriteIcon(PasswordViewModel password) {
    favorite = password.favorite;
    passwordViewModel = password;
  }

  @override
  State<StatefulWidget> createState() => _FavoriteIconState();
}

class _FavoriteIconState extends State<FavoriteIcon> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        widget.passwordViewModel.favorite = widget.favorite = !widget.favorite;
        setState(() {});
      },
      icon: widget.favorite
          ? const Icon(Icons.star, color: Colors.yellow)
          : const Icon(Icons.star_border, color: Colors.yellow),
    );
  }
}
