import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


import '../../constant/route.constant.dart';
import 'custom_navbar.dart';

class ScaffoldWithNavBar extends StatelessWidget {
  final Widget child;
  const ScaffoldWithNavBar({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();

    int currentIndex = 0;
    if (location.contains(UserRoute.savingPath)) {
      currentIndex = 1;
    } else if (location.contains(UserRoute.cartPath)) {
      currentIndex = 2;
    } else if (location.contains(UserRoute.profilePath)) {
      currentIndex = 3;
    }

    return Scaffold(
      body: child,
      bottomNavigationBar:  CustomNavBar(
        currentIndex: currentIndex,
        onTabSelected: (index) {
          switch (index) {

            case 0:
              context.goNamed(UserRoute.home);
              break;
            case 1:
              context.goNamed(UserRoute.saving);
              break;
            case 2:
              context.goNamed(UserRoute.cart);
              break;
            case 3:
              context.goNamed(UserRoute.profile);
              break;
          }
        },
      ),
    );
  }
}