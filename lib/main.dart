import 'package:flutter/material.dart';
import 'package:flutter_p4/page/beranda_page.dart';
import 'package:flutter_p4/page/profile_page.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const MainNavigation(), 
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentPage = 0;

  String _name = '';
  String _city = '';
  String _role = '';

  void _onBiodataSubmitted(String name, String city, String role) {
    setState(() {
      _name = name;
      _city = city;
      _role = role;
    });
  }
  void _onBiodataDeleted() {
  setState(() {
    _name = '';
    _city = '';
    _role = '';
  });
}

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      BerandaPage(
        onBiodataSubmitted: _onBiodataSubmitted,
        onBiodataDeleted: _onBiodataDeleted, 
      ),
      ProfilePage(
        name: _name,
        city: _city,
        role: _role,
      ),
    ];

    return Scaffold(
      body: pages[currentPage],
      bottomNavigationBar: SalomonBottomBar(
        currentIndex: currentPage,
        onTap: (i) => setState(() => currentPage = i),
        items: [
          SalomonBottomBarItem(
            icon: const Icon(Icons.home),
            title: const Text("Home"),
            selectedColor: Colors.blue,
          ),
          SalomonBottomBarItem(
            icon: const Icon(Icons.person),
            title: const Text("Profile"),
            selectedColor: Colors.blue,
          ),
        ],
      ),
    );
  }
}