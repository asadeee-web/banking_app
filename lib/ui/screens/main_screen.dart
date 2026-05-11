import 'package:banking_app/ui/screens/dashboard/dashboard_screen.dart';
import 'package:banking_app/ui/screens/add_money/add_money_view.dart';
import 'package:banking_app/ui/screens/profile/profile_view.dart';
import 'package:banking_app/ui/screens/map/map_view.dart';
import 'package:banking_app/ui/screens/settings/settings_view.dart';
import 'package:banking_app/ui/widgets/custom_bottom_nav.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    // const MapScreen(),
    const AddMoneyScreen(), // Linking Transfer/Add Money for demo
    const SettingsScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
