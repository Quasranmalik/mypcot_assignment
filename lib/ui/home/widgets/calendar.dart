import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

import '../../core/themes/colors.dart';

class Calendar extends StatelessWidget {
  const Calendar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('January, 23 2021', style: TextStyle(fontSize: 12)),
                Text(
                  'Today',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
              ],
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15.0,
                  vertical: 6,
                ),
                child: Row(
                  children: [
                    Text(
                      'TIMELINE',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Icon(Icons.arrow_drop_down, color: AppColors.textPrimary),
                  ],
                ),
              ),
            ),

            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 6,
                ),
                child: Row(
                  children: [
                    SvgPicture.asset('assets/svg/calendar.svg'),
                    Gap(5),
                    Text(
                      'JAN,2021',
                      style: TextStyle(fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        Gap(30),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Text(
                  'MON',
                  style: TextStyle(color: AppColors.textPrimary.withAlpha(100)),
                ),
                Text('20', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Column(
              children: [
                Text(
                  'TUE',
                  style: TextStyle(color: AppColors.textPrimary.withAlpha(100)),
                ),
                Text('21', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Column(
              children: [
                Text(
                  'WED',
                  style: TextStyle(color: AppColors.textPrimary.withAlpha(100)),
                ),
                Text('22', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Column(
              children: [
                Text('THU'),
                Text('23', style: TextStyle(fontWeight: FontWeight.bold)),
                Gap(4),
                CircleAvatar(radius: 3,backgroundColor: AppColors.textPrimary,)
              ],
            ),
            Column(
              children: [
                Text(
                  'FRI',
                  style: TextStyle(color: AppColors.textPrimary.withAlpha(100)),
                ),
                Text('24', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Column(
              children: [
                Text(
                  'SAT',
                  style: TextStyle(color: AppColors.textPrimary.withAlpha(100)),
                ),
                Text('25', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            Column(
              children: [
                Text(
                  'SUN',
                  style: TextStyle(color: AppColors.textPrimary.withAlpha(100)),
                ),
                Text('26', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
