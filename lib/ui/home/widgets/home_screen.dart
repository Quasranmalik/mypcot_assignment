import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:mypcot_assignment/ui/home/widgets/dashboard.dart';
import 'package:mypcot_assignment/ui/home/widgets/home_header.dart';

import 'calendar.dart';
import 'order_card.dart';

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

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Gap(20),
              HomeHeader(),
              Gap(20),
              Dashboard(),
              Gap(30),
              Calendar(),
              Gap(30),
              OrderCard(),
            ],
          ),
        ),
      ),
    );
  }
}
