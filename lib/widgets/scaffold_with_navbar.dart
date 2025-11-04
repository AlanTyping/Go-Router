import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ScaffoldWithNavbar extends StatelessWidget {
  final Widget child;
  const ScaffoldWithNavbar({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey bottomNavigationKey = GlobalKey();

    return Scaffold(
      bottomNavigationBar: NavigationBar(
        key: bottomNavigationKey,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.abc_sharp),
            icon: Icon(Icons.home_outlined),
            label: 'A',
          ),
          NavigationDestination(
            icon: Badge(child: Icon(Icons.baby_changing_station_sharp)),
            label: 'B',
          ),
          NavigationDestination(
            icon: Badge(label: Text('2'), child: Icon(Icons.cable_outlined)),
            label: 'C',
          ),
        ],
      ),
      body: child,
    );
  }
}
