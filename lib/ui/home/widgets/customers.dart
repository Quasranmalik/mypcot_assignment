import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mypcot_assignment/ui/home/widgets/distribute_photos.dart';

import '../../core/themes/colors.dart';

class Customers extends StatelessWidget {
  const Customers({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(top: 10),
      color: DashboardCardColors.customers.background,
      clipBehavior: Clip.none,
      child: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          Positioned(left: 20, top: 40, child: _buildIllustration()),

          Positioned(left: 20, bottom: 25, child: _buildButton()),

          Positioned(top: 70, right: 10, child: _buildCard2()),

          Positioned(top: -10, right: 20, child: _buildCard1()),

          Positioned(top: 160, right: 20, child: _buildCard3()),
        ],
      ),
    );
  }

  Widget _buildCard3() {
    return DistributePhotos(
      alignment: Alignment.centerRight,
      card: _buildCard3WithoutPhotos(),
      photos: [
        CircleAvatar(child: Icon(Icons.person)),
        CircleAvatar(child: Icon(Icons.person)),
      ],
    );
  }

  Card _buildCard2() {
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.only(
          left: 10,
          right: 30,
          top: 10,
          bottom: 30,
        ),
        child: Text(
          '1.8%',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Card _buildCard3WithoutPhotos() {
    return Card(
      child: Padding(
        padding: EdgeInsetsGeometry.only(
          left: 10,
          right: 50,
          top: 10,
          bottom: 10,
        ),
        child: Column(
          children: [
            Row(
              children: [
                Text('10', style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold)),
                Text(' Active', style: TextStyle(fontSize: 12)),
              ],
            ),
            Text('Customers'),
          ],
        ),
      ),
    );
  }

  Card _buildCard1WithoutPhotos() {
    return Card(
      color: DashboardCardColors.customers.accent,
      child: Padding(
        padding: EdgeInsets.only(left: 10, right: 10, top: 10, bottom: 30),
        child: Column(
          children: [
            Text.rich(
              TextSpan(
                style: TextStyle(color: Colors.white),
                children: [
                  TextSpan(
                    text: '15',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: ' New customers'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  FilledButton _buildButton() {
    return FilledButton(
      onPressed: () {},
      style: FilledButton.styleFrom(
        backgroundColor: DashboardCardColors.customers.accent,
      ),
      child: Text('View Customers'),
    );
  }

  DecoratedBox _buildIllustration() {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(90),
      ),
      child: SvgPicture.asset('assets/svg/customers-illustration.svg'),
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
}
