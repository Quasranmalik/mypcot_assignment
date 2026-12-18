import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:mypcot_assignment/ui/home/widgets/distribute_photos.dart';

import '../../core/themes/colors.dart';

class Subscriptions extends StatelessWidget {
  const Subscriptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(top: 10),
      clipBehavior: Clip.none,
      color: DashboardCardColors.subscriptions.background,
      child: Stack(
        fit: StackFit.expand,
        clipBehavior: Clip.none,
        children: [
          Positioned(left: 20, top: 40, child: _buildIllustration()),

          Positioned(left: 30, bottom: 25, child: _buildButton()),
          Positioned(right: 30, top: 70, child: _buildCard2()),

          Positioned(top: -10, right: 50, child: _buildCard1()),

          Positioned(
            top: 160,
            right: 20,
            child: _buildCard3(),
          ),
        ],
      ),
    );
  }

  Card _buildCard3() {
    return Card(
            child: Padding(
              padding: const EdgeInsets.only(
                left: 15,
                right: 15,
                top: 12,
                bottom: 10,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '119',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: ' Pending',
                          style: TextStyle(fontSize: 10),
                        ),
                      ],
                    ),
                  ),

                  Text('Deliveries'),
                ],
              ),
            ),
          );
  }

  Card _buildCard2() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.only(
          left: 15,
          right: 15,
          top: 12,
          bottom: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '10',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: ' Active', style: TextStyle(fontSize: 10)),
                ],
              ),
            ),

            Text('Subscriptions'),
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
      ],
    );
  }

  Card _buildCard1WithoutPhotos() {
    return Card(
      color: DashboardCardColors.subscriptions.accent,
      child: Padding(
        padding: EdgeInsets.only(left: 20, right: 20, top: 10, bottom: 30),
        child: Column(
          children: [
            Text.rich(
              TextSpan(
                style: TextStyle(color: Colors.white),
                children: [
                  TextSpan(
                    text: '03',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  TextSpan(text: ' deliveries'),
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
        backgroundColor: DashboardCardColors.subscriptions.accent,
      ),
      child: Text('Subscriptions'),
    );
  }

  DecoratedBox _buildIllustration() {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(90),
      ),
      child: SvgPicture.asset('assets/svg/subscriptions-illustration.svg'),
    );
  }
}
