import 'package:flutter/material.dart';
import '../widgets/liquid_glass_nav.dart';
import 'home_screen.dart';
import 'chats_screen.dart';
import 'map_screen.dart';
import 'store_screen.dart';
import 'profile_screen.dart';

class MainWrapper extends StatefulWidget {
  const MainWrapper({super.key});

  @override
  State<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends State<MainWrapper> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const ChatsScreen(),
    const MapScreen(),
    const StoreScreen(),
    const ProfileScreen(),
  ];

  void _onNavItemSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // The current screen
          IndexedStack(index: _selectedIndex, children: _screens),

          // Floating Liquid Glass Navigation
          LiquidGlassNav(
            selectedIndex: _selectedIndex,
            onItemSelected: _onNavItemSelected,
          ),
        ],
      ),
    );
  }
}
