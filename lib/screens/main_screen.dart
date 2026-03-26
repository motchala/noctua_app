import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'explore_screen.dart';
import 'now_playing_screen.dart';
import 'library_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const ExploreScreen(),
    const NowPlayingScreen(),
    const LibraryScreen(),
    const ProfileScreen(),
  ];

  final List<String> _labels = [
    'Home',
    'Explore',
    'Playing',
    'Library',
    'Profile',
  ];

  final List<IconData> _icons = [
    Icons.home_outlined,
    Icons.explore_outlined,
    Icons.play_circle_outline,
    Icons.library_music_outlined,
    Icons.person_outline,
  ];

  final List<IconData> _activeIcons = [
    Icons.home,
    Icons.explore,
    Icons.play_circle_filled,
    Icons.library_music,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Column(
        children: [
          // Page content
          Expanded(
            child: IndexedStack(
              index: _currentIndex,
              children: _pages,
            ),
          ),

          // Tap to return to Hero — thin pill bar
          GestureDetector(
            onTap: () {
              Navigator.pushReplacementNamed(context, '/');
            },
            child: Container(
              width: double.infinity,
              color: const Color(0xFF121212),
              padding: const EdgeInsets.only(top: 6, bottom: 10),
              child: Center(
                child: Container(
                  width: 80,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A1A),
          border: Border(
            top: BorderSide(color: Colors.white.withOpacity(0.07), width: 1),
          ),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 60,
            child: Row(
              children: List.generate(_labels.length, (index) {
                final isSelected = _currentIndex == index;
                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => setState(() => _currentIndex = index),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          isSelected ? _activeIcons[index] : _icons[index],
                          color: isSelected
                              ? const Color(0xFFF5C518)
                              : const Color(0xFF6B6B6B),
                          size: 22,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          _labels[index],
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                            color: isSelected
                                ? const Color(0xFFF5C518)
                                : const Color(0xFF6B6B6B),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
