import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import '../../core/themes/colors.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'New order created',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                  Gap(15),
                  Text(
                    'New Order created with Order',
                    style: TextStyle(fontSize: 12, color: Colors.black),
                  ),
                  Gap(30),
                  Text('09:00 AM',style:TextStyle(fontSize:11,color:AppColors.activityAccent,fontWeight: FontWeight.w700)),
                  Gap(5),
                  Text('→',style:TextStyle(fontSize:15,color:AppColors.activityAccent,fontWeight: FontWeight.w700))
                ],
              ),
            ),
            CircleAvatar(
              radius: 30,
              backgroundColor: AppColors.activityAccent,
              child: SvgPicture.asset('assets/svg/order-card.svg'),
            ),
          ],
        ),
      ),
    );
  }
}
