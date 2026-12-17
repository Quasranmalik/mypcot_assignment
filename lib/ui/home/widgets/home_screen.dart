import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {},
          icon: SvgPicture.asset('assets/svg/leading_icon.svg'),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset('assets/svg/like.svg'),
          ),
          IconButton(
            onPressed: () {},
            icon: Badge.count(
              count: 2,
              backgroundColor: Colors.red,
              offset: Offset(0, 1),
              child: SvgPicture.asset('assets/svg/trailing_icon.svg'),
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: CircleAvatar(
              radius: 16,
              backgroundImage: AssetImage('assets/jpeg/profile.jpeg'),
            ),
          ),
        ],
      ),
    );
  }
}
