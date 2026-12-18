import 'package:flutter/material.dart';
import 'package:mypcot_assignment/ui/home/widgets/customers.dart';
import 'package:mypcot_assignment/ui/home/widgets/orders.dart';
import 'package:mypcot_assignment/ui/home/widgets/subscriptions.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  static const dashboardHeight = 280.0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,

        child: Row(
          spacing: 30,
          children: [
            SizedBox(
              width: constraints.maxWidth,
              height: dashboardHeight,
              child: Orders(),
            ),
            SizedBox(
              width: constraints.maxWidth,
              height: dashboardHeight,
              child: Subscriptions(),
            ),
            SizedBox(
              width: constraints.maxWidth,
              height: dashboardHeight,
              child: Customers(),
            ),
          ],
        ),
      ),
    );
  }
}
