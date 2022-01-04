// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'package:nextcloud_password_client/models/base_model.dart';
import 'package:nextcloud_password_client/models/view_model_interface.dart';

class FavoriteIcon extends StatefulWidget {
  late final bool favorite;
  final BaseModel baseModel;
  FavoriteIcon(this.baseModel, this.favorite, {Key? key}) : super(key: key) {}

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
        widget.favorite = !widget.favorite;
        (widget.baseModel as ViewModelInterface)
            .setFavorite(context, widget.favorite);
        setState(() {});
      },
      icon: widget.favorite
          ? const Icon(Icons.star, color: Colors.yellow)
          : const Icon(Icons.star_border, color: Colors.yellow),
    );
  }
}
