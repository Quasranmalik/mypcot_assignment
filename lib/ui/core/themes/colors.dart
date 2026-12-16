import 'package:flutter/material.dart';

abstract final class AppColors {
  static const textPrimary = Color(0xFF2C3D63);
  static const navBackground = Color(0xFF2C3D63); // FAB
  static const dateSelected = Color(0xFF0F8181);
  static const activityAccent = Color(0xFFFE804E);
}

class DashboardCardColors {
  const DashboardCardColors({required this.background, required this.accent});

  final Color background;
  final Color accent; // button and popup badge

  static const orders = DashboardCardColors(
    background: Color(0xFF33A1CC),
    accent: Color(0xFFCC5E33),
  );
  static const subscriptions = DashboardCardColors(
    background: Color(0xFFDCB223),
    accent: Color(0xFF234DDC),
  );
  static const customers = DashboardCardColors(
    background: Color(0xFF31CE95),
    accent: Color(0xFFCE316A),
  );
}