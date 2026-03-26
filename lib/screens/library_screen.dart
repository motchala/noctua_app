import 'package:flutter/material.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _selectedTab = 0;

  static const List<String> _tabs = ['Playlists', 'Albums', 'Artists'];

  static const List<Map<String, String>> _playlists = [
    {'name': 'Liked Songs', 'count': '4296 songs'},
    {'name': 'Favourites', 'count': '1075 songs'},
    {'name': 'Tugtugan sa Jeep pa Cubao', 'count': '453 songs'},
    {'name': 'Eto RnB ka muna boss', 'count': '237 songs'},
    {'name': "hindi ba'ko kamahal mahal?", 'count': '143 songs'},
    {'name': 'Anime OP & ED', 'count': '514 songs'},
  ];

  static const List<Map<String, String>> _albums = [
    {'name': 'Nicole', 'count': 'NIKI'},
    {'name': 'Blonde', 'count': 'Frank Ocean'},
    {'name': 'Meteor Shower', 'count': 'Cup of Joe'},
    {'name': 'Nicole Album', 'count': 'NIKI'},
    {'name': 'Slow Rush', 'count': 'Tame Impala'},
  ];

  static const List<Map<String, String>> _artists = [
    {'name': 'NIKI', 'count': '312 songs'},
    {'name': 'Bruno Major', 'count': '48 songs'},
    {'name': 'Cup of Joe', 'count': '87 songs'},
    {'name': 'Frank Ocean', 'count': '92 songs'},
    {'name': 'Aziz Hedra', 'count': '64 songs'},
  ];

  List<Map<String, String>> get _currentList {
    switch (_selectedTab) {
      case 0:
        return _playlists;
      case 1:
        return _albums;
      case 2:
        return _artists;
      default:
        return _playlists;
    }
  }

  String _subtitleLabel(int tabIndex, String count) {
    switch (tabIndex) {
      case 0:
        return 'Playlist  •  $count';
      case 1:
        return 'Album  •  $count';
      case 2:
        return 'Artist  •  $count';
      default:
        return count;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //Header
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 24, 22, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUR MUSIC',
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.8,
                  ),
                ),
                const Text(
                  'Library',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 18),

                // Tabs
                Row(
                  children: List.generate(_tabs.length, (index) {
                    final isSelected = _selectedTab == index;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedTab = index),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFF5C518)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(20),
                          border: isSelected
                              ? null
                              : Border.all(
                                  color: const Color(0xFF3A3A3A),
                                  width: 1,
                                ),
                        ),
                        child: Text(
                          _tabs[index],
                          style: TextStyle(
                            color: isSelected ? Colors.black : Colors.grey[500],
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 16),

                // Sort row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.swap_vert,
                          color: Colors.grey[500],
                          size: 17,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Recents',
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.grid_view_rounded,
                      color: Colors.grey[500],
                      size: 18,
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          //List 
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(22, 6, 22, 20),
              child: Column(
                children: _currentList.map((item) {
                  return _LibraryItem(
                    name: item['name']!,
                    subtitle: _subtitleLabel(
                      _selectedTab,
                      item['count']!,
                    ),
                    isArtist: _selectedTab == 2,
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//Library Item Tile

class _LibraryItem extends StatelessWidget {
  final String name;
  final String subtitle;
  final bool isArtist;

  const _LibraryItem({
    required this.name,
    required this.subtitle,
    this.isArtist = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          // Thumbnail
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(isArtist ? 29 : 10),
            ),
            child: Icon(
              isArtist ? Icons.person : Icons.queue_music,
              color: const Color(0xFF555555),
              size: 24,
            ),
          ),
          const SizedBox(width: 14),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.more_horiz, color: Colors.grey[700], size: 20),
        ],
      ),
    );
  }
}
