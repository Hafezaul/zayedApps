
import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;

  const BottomNav({super.key, required this.selectedIndex, required this.onItemTapped});

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      onDestinationSelected: onItemTapped,
      indicatorColor: const Color(0xffd4ac0d),
      selectedIndex: selectedIndex,
      backgroundColor: const Color(0xffffffff),
      destinations: const <Widget>[
        NavigationDestination(
          selectedIcon: Icon(Icons.home_rounded, color: Color(0xffd4ac0d)),
          icon: Icon(Icons.home_rounded, color: Color(0xff9e9e9e)),
          label: 'Beranda',
        ),
        NavigationDestination(
          selectedIcon: Icon(Icons.info_rounded, color: Color(0xffd4ac0d)),
          icon: Icon(Icons.info_rounded, color: Color(0xff9e9e9e)),
          label: 'Informasi',
        ),
        NavigationDestination(
          selectedIcon: Icon(Icons.volunteer_activism_rounded, color: Colors.transparent),
          icon: Icon(Icons.volunteer_activism_rounded, color: Colors.transparent),
          label: 'ZIS',
        ),
        NavigationDestination(
          selectedIcon: Icon(Icons.miscellaneous_services_rounded, color: Color(0xffd4ac0d)),
          icon: Icon(Icons.miscellaneous_services_rounded, color: Color(0xff9e9e9e)),
          label: 'Layanan',
        ),
        NavigationDestination(
          selectedIcon: Icon(Icons.person_rounded, color: Color(0xffd4ac0d)),
          icon: Icon(Icons.person_rounded, color: Color(0xff9e9e9e)),
          label: 'Profil',
        ),
      ],
    );
  }
}
