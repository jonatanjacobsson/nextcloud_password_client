import 'package:flutter/material.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:nextcloud_password_client/models/base_model.dart';

class FavoriteIcon extends StatefulWidget {
  bool favorite = false;
  late BaseModel baseModel;
  FavoriteIcon(BaseModel object, {Key? key}) : super(key: key) {
    favorite = object.favorite;
    baseModel = object;
  }

  @override
  State<StatefulWidget> createState() => _FavoriteIconState();
}

class _FavoriteIconState extends State<FavoriteIcon> {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      iconSize: 20,
      splashRadius: 20,
      onPressed: () {
        widget.baseModel.favorite = widget.favorite = !widget.favorite;
        setState(() {});
        showToast("not yet implemented", context:context);
      },
      icon: widget.favorite
          ? const Icon(Icons.star, color: Colors.yellow)
          : const Icon(Icons.star_border, color: Colors.yellow),
    );
  }
}
