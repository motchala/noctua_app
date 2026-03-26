import 'package:flutter/material.dart';

class NowPlayingScreen extends StatefulWidget {
  const NowPlayingScreen({super.key});

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  bool _isPlaying = true;
  bool _isShuffle = false;
  bool _isRepeat = false;
  bool _isLiked = false;
  double _progress = 0.39; // 2:12 / 5:36

  String _formatTime(double progress) {
    const totalSeconds = 336; // 5:36
    final elapsed = (progress * totalSeconds).round();
    final m = elapsed ~/ 60;
    final s = elapsed % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          //  Top bar 
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 14, 8, 0),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left,
                      color: Colors.white, size: 28),
                  onPressed: () {},
                ),
                const Expanded(
                  child: Text(
                    'NOW PLAYING',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      letterSpacing: 1.8,
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.more_vert, color: Colors.white),
                  onPressed: () {},
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          //  Album Art 
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Container(
              height: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF3A3A4A), Color(0xFF1E1E2E)],
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFF5C518).withOpacity(0.18),
                    blurRadius: 40,
                    spreadRadius: 4,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.album,
                  color: Color(0xFF444455),
                  size: 90,
                ),
              ),
            ),
          ),

          const SizedBox(height: 26),

          //  Song Info 
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Oceans & Engines',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 20,
                          letterSpacing: -0.3,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'NIKI  •  Nicole Album',
                        style: TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() => _isLiked = !_isLiked),
                  child: Icon(
                    _isLiked ? Icons.favorite : Icons.favorite_border,
                    color: _isLiked
                        ? const Color(0xFFF5C518)
                        : const Color(0xFF888888),
                    size: 26,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          //  Progress Slider 
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    activeTrackColor: const Color(0xFFF5C518),
                    inactiveTrackColor: const Color(0xFF3A3A3A),
                    thumbColor: const Color(0xFFF5C518),
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 6,
                    ),
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 14,
                    ),
                    trackHeight: 3,
                  ),
                  child: Slider(
                    value: _progress,
                    onChanged: (value) {
                      setState(() => _progress = value);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _formatTime(_progress),
                        style: const TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 12,
                        ),
                      ),
                      const Text(
                        '5:36',
                        style: TextStyle(
                          color: Color(0xFF888888),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          //  Playback Controls 
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Shuffle
                IconButton(
                  icon: Icon(
                    Icons.shuffle,
                    color: _isShuffle
                        ? const Color(0xFFF5C518)
                        : const Color(0xFF888888),
                    size: 22,
                  ),
                  onPressed: () => setState(() => _isShuffle = !_isShuffle),
                ),

                // Previous
                IconButton(
                  icon: const Icon(
                    Icons.skip_previous,
                    color: Colors.white,
                    size: 34,
                  ),
                  onPressed: () => setState(() => _progress = 0),
                ),

                // Play / Pause
                GestureDetector(
                  onTap: () => setState(() => _isPlaying = !_isPlaying),
                  child: Container(
                    width: 66,
                    height: 66,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5C518),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFF5C518).withOpacity(0.35),
                          blurRadius: 20,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Icon(
                      _isPlaying ? Icons.pause : Icons.play_arrow,
                      color: Colors.black,
                      size: 34,
                    ),
                  ),
                ),

                // Next
                IconButton(
                  icon: const Icon(
                    Icons.skip_next,
                    color: Colors.white,
                    size: 34,
                  ),
                  onPressed: () => setState(() => _progress = 1.0),
                ),

                // Repeat
                IconButton(
                  icon: Icon(
                    Icons.repeat,
                    color: _isRepeat
                        ? const Color(0xFFF5C518)
                        : const Color(0xFF888888),
                    size: 22,
                  ),
                  onPressed: () => setState(() => _isRepeat = !_isRepeat),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
