
import 'package:flutter/material.dart';
import 'screens/beranda_screen.dart';
import 'screens/informasi_screen.dart';
import 'screens/layanan_screen.dart';
import 'screens/profil_screen.dart';
import 'screens/zis_screen.dart';
import 'widgets/bottom_nav.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Masjid Raya Sheikh Zayed',
      theme: ThemeData(
        primaryColor: const Color(0xff1a5276),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff1a5276)),
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    BerandaScreen(),
    InformasiScreen(),
    ZisScreen(),
    LayananScreen(),
    ProfilScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNav(selectedIndex: _selectedIndex, onItemTapped: _onItemTapped),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _onItemTapped(2),
        backgroundColor: _selectedIndex == 2 ? const Color(0xffd4ac0d) : const Color(0xff1a5276),
        shape: const CircleBorder(),
        elevation: 5,
        child: const Icon(Icons.volunteer_activism_rounded, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
