import 'package:go_router/go_router.dart';
import 'package:mypcot_assignment/routing/routes.dart';
import 'package:mypcot_assignment/ui/customers/widgets/customers_screen.dart';
import 'package:mypcot_assignment/ui/home/widgets/home_screen.dart';
import 'package:mypcot_assignment/ui/khata/widgets/khata_screen.dart';
import 'package:mypcot_assignment/ui/main_layout.dart';
import 'package:mypcot_assignment/ui/orders/widgets/orders_screen.dart';

final router = GoRouter(
  initialLocation: Routes.home,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) {
        return MainLayout(navigationShell: shell);
      },
      branches: [
        StatefulShellBranch(
          initialLocation: Routes.home,
          routes: [
            GoRoute(
              path: Routes.home,
              builder: (context, state) {
                return HomeScreen();
              },
            ),
          ],
        ),

        StatefulShellBranch(
          initialLocation: Routes.customers,
          routes: [
            GoRoute(
              path: Routes.customers,
              builder: (context, state) {
                return CustomersScreen();
              },
            ),
          ],
        ),

        StatefulShellBranch(
          initialLocation: Routes.khata,
          routes: [
            GoRoute(
              path: Routes.khata,
              builder: (context, state) {
                return KhataScreen();
              },
            ),
          ],
        ),

        StatefulShellBranch(
          initialLocation: Routes.orders,
          routes: [
            GoRoute(
              path: Routes.orders,
              builder: (context, state) {
                return OrdersScreen();
              },
            ),
          ],
        ),
      ],
    ),
  ],
);
