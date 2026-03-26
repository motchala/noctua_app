import 'package:flutter/material.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  static const List<Map<String, dynamic>> _genres = [
    {
      'label': 'Lo-Fi',
      'colors': [Color(0xFF7C4DFF), Color(0xFF448AFF)],
    },
    {
      'label': 'Electronic',
      'colors': [Color(0xFFAA00FF), Color(0xFFD500F9)],
    },
    {
      'label': 'R&B',
      'colors': [Color(0xFFFF5722), Color(0xFFFFC107)],
    },
    {
      'label': 'Indie Pop',
      'colors': [Color(0xFF1A237E), Color(0xFF311B92)],
    },
    {
      'label': 'Pop',
      'colors': [Color(0xFF00BCD4), Color(0xFF43A047)],
    },
    {
      'label': 'Hip-hop',
      'colors': [Color(0xFFE91E63), Color(0xFF76FF03)],
    },
  ];

  static const List<Map<String, String>> _charts = [
    {'rank': '1', 'title': 'golden hour', 'artist': 'JVKE'},
    {'rank': '2', 'title': 'Multo', 'artist': 'Cup of Joe'},
    {'rank': '3', 'title': "Somebody's Pleasure", 'artist': 'Aziz Hedra'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //  Header 
            Text(
              'DISCOVER',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.8,
              ),
            ),
            const Text(
              'Explore',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),

            const SizedBox(height: 18),

            //  Search bar 
            Container(
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFF242424),
                borderRadius: BorderRadius.circular(23),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  Icon(Icons.search, color: Colors.grey[600], size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      decoration: InputDecoration(
                        hintText: 'Artist, songs, podcasts...',
                        hintStyle: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            //  Browse Genres 
            Text(
              'BROWSE GENRES',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.8,
              ),
            ),

            const SizedBox(height: 14),

            // 2-column genre grid using Column + Row pattern
            Column(
              children: [
                for (int i = 0; i < _genres.length; i += 2)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: _GenreCard(
                            label: _genres[i]['label'] as String,
                            colors: (_genres[i]['colors'] as List<Color>),
                          ),
                        ),
                        const SizedBox(width: 12),
                        if (i + 1 < _genres.length)
                          Expanded(
                            child: _GenreCard(
                              label: _genres[i + 1]['label'] as String,
                              colors:
                                  (_genres[i + 1]['colors'] as List<Color>),
                            ),
                          )
                        else
                          const Expanded(child: SizedBox()),
                      ],
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 10),

            //  Top Charts 
            Text(
              'TOP CHARTS',
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.8,
              ),
            ),

            const SizedBox(height: 14),

            Column(
              children: _charts
                  .map((c) => _ChartTile(
                        rank: c['rank']!,
                        title: c['title']!,
                        artist: c['artist']!,
                      ))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

//  Genre Card 

class _GenreCard extends StatelessWidget {
  final String label;
  final List<Color> colors;

  const _GenreCard({required this.label, required this.colors});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.all(14),
      child: Align(
        alignment: Alignment.bottomLeft,
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}

//  Chart Tile 

class _ChartTile extends StatelessWidget {
  final String rank;
  final String title;
  final String artist;

  const _ChartTile({
    required this.rank,
    required this.title,
    required this.artist,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: Text(
              rank,
              style: const TextStyle(
                color: Color(0xFFF5C518),
                fontWeight: FontWeight.w800,
                fontSize: 17,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.music_note,
              color: Color(0xFF555555),
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  artist,
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.more_horiz, color: Colors.grey[600]),
        ],
      ),
    );
  }
}
