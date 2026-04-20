import 'package:flutter/material.dart';
import 'package:lowkey/models/nav_item.dart';
import 'package:lowkey/pages/screen/home_screen.dart';
import 'package:lowkey/pages/screen/screen_profile.dart';
import 'package:lowkey/pages/screen/video_screen.dart';
import 'package:lowkey/pages/screen/challenge_screen.dart';
import 'package:lowkey/pages/screen/health_screen.dart';
//import 'package:lowkey/pages/screen/profile_screen.dart';
import 'package:lowkey/widgets/floation_navbar.dart';

class LoginToNewPage extends StatefulWidget {
  const LoginToNewPage({super.key});

  @override
  State<LoginToNewPage> createState() => _LoginToNewPageState();
}

class _LoginToNewPageState extends State<LoginToNewPage> {
  int currentIndex = 0;

  final List<Widget> _pages = const [
    HomeScreen(),
    VideoScreen(),
    ChallengeScreen(),
    HealthScreen(),
    //ProfileScreen(),
    ScreenProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 80),
              child: _pages[currentIndex],
            ),
          ),
          Positioned(
            bottom: MediaQuery.of(context).padding.bottom + 12,
            left: 12,
            right: 12,
            child: FloationNavbar(
              items: navItems,
              currentIndex: currentIndex,
              onTap: (i) => setState(() => currentIndex = i),
            ),
          ),
        ],
      ),
    );
  }
}
