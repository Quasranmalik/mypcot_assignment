import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mypcot_assignment/ui/home/widgets/distribute_photos.dart';

import '../../core/themes/colors.dart';

class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(top: 10),
      clipBehavior: Clip.none,
      color: DashboardCardColors.orders.background,
      child: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          Positioned(left: 25, top: 40, child: _buildIllustration()),

          Positioned(bottom: 25, left: 25, child: _buildButton()),

          Positioned(right: 30, top: -10, child: _buildCard1()),

          Positioned(top: 120, right: 30, child: _buildCard2()),
        ],
      ),
    );
  }

  Widget _buildCard2() {
    return DistributePhotos(
      card: _buildCard2WithoutPhotos(),
      photos: [
        CircleAvatar(child: Icon(Icons.person)),
        CircleAvatar(child: Icon(Icons.person)),
      ],
    );
  }

  Card _buildCard2WithoutPhotos() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.only(left: 15, right: 15, top: 8, bottom: 25),
        child: Column(
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '02', style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold)),
                  TextSpan(text: ' Pending', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),

            Text('Orders from'),
          ],
        ),
      ),
    );
  }

  Widget _buildCard1() {
    return DistributePhotos(
      card: _buildCard1WithoutPhotos(),
      photos: [
        CircleAvatar(child: Icon(Icons.person)),
        CircleAvatar(child: Icon(Icons.person)),
        CircleAvatar(child: Icon(Icons.person)),
      ],
    );
  }

  Card _buildCard1WithoutPhotos() {
    return Card(
      color: DashboardCardColors.orders.accent,
      child: Padding(
        padding: EdgeInsetsGeometry.only(
          left: 12,
          right: 12,
          top: 8,
          bottom: 30,
        ),
        child: Column(
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: 'You have '),
                  TextSpan(text: '3', style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold)),
                  TextSpan(text: ' active'),
                ],
              ),
              style: TextStyle(color: Colors.white),
            ),
            Text('orders from', style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  FilledButton _buildButton() {
    return FilledButton(
      onPressed: () {},
      style: FilledButton.styleFrom(
        backgroundColor: DashboardCardColors.orders.accent,
        padding: EdgeInsets.symmetric(horizontal: 40),
      ),
      child: Text('Orders'),
    );
  }

  DecoratedBox _buildIllustration() {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(90),
      ),
      child: SvgPicture.asset('assets/svg/orders-illustration.svg'),
    );
  }
}
