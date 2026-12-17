import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:mypcot_assignment/ui/core/themes/colors.dart';

class MainLayout extends StatelessWidget {
  const MainLayout({super.key, required this._navigationShell});

  final StatefulNavigationShell _navigationShell;

  static const items = [
    (icon: 'assets/svg/home.svg', label: 'Home'),
    (icon: 'assets/svg/customers.svg', label: 'Customers'),
    (icon: 'assets/svg/khata.svg', label: 'Khata'),
    (icon: 'assets/svg/orders.svg', label: 'Orders'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.navBackground,
        foregroundColor: Colors.white,
        shape:const CircleBorder(),
        child: Icon(Icons.add),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _navigationShell.currentIndex,
        onDestinationSelected: _navigationShell.goBranch,
        destinations: items
            .map(
              (item) => NavigationDestination(
                icon: SvgPicture.asset(item.icon),
                label: item.label,
              ),
            )
            .toList(),
      ),

      body: _navigationShell,
    );
  }
}
