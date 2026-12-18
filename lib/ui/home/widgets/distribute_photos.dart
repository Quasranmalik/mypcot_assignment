import 'package:flutter/cupertino.dart';

class DistributePhotos extends StatelessWidget {
  const DistributePhotos({super.key, required this.card, required this.photos, this.alignment=Alignment.bottomCenter});
  final Alignment alignment;
  final Widget card;
  final List<Widget> photos;

  @override
  Widget build(BuildContext context) {
    final n = photos.length;
    const double spacing = 20.0;
    final double start = -((n - 1) * spacing) / 2;
    final double verticalOffset = switch(alignment){
      Alignment.bottomCenter || Alignment.bottomLeft || Alignment.bottomRight => 14.0,
      Alignment.topCenter || Alignment.topLeft || Alignment.topRight => -14,
      _ => 0.0
    };
    return Stack(
      alignment: alignment,
      children: [
        card,
        for (var i = 0; i < n; i++ ) Transform.translate(
          offset: Offset(start + spacing * i, verticalOffset), child: photos[i],),
      ],
    );
  }
}
