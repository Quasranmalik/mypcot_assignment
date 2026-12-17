import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            Text.rich(
              TextSpan(
                text: 'Welcome ',
                style: TextStyle(fontSize: 20),
                children: [
                  TextSpan(text: 'Mypcot ', style: TextStyle(fontSize: 20)),
                  TextSpan(text: '!!', style: TextStyle(fontSize: 25)),
                ],
              ),
            ),

            Text('here is your dashboard....')
          ],
        ),

        IconButton(
          onPressed: () {},
          icon: SvgPicture.asset('assets/svg/search.svg'),
          style:IconButton.styleFrom(elevation:1,shadowColor: Colors.black.withValues(alpha: 0.07))
        ),
      ],
    );
  }
}
