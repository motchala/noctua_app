import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.history, 'label': 'Listening History'},
    {'icon': Icons.volume_up_outlined, 'label': 'Audio Quality'},
    {'icon': Icons.download_outlined, 'label': 'Downloads'},
    {'icon': Icons.headset_mic_outlined, 'label': 'Help & Support'},
    {'icon': Icons.info_outline, 'label': 'FAQ'},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 32),

            //  Avatar 
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                color: Color(0xFFF5C518),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Text(
                  'FR',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 14),

            //  Name 
            const Text(
              'Frederick Rosales',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.3,
              ),
            ),

            const SizedBox(height: 5),

            //  Username + badge 
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '@kv_rkijee',
                  style: TextStyle(color: Colors.grey[500], fontSize: 14),
                ),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5C518).withOpacity(0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFFF5C518).withOpacity(0.4),
                      width: 1,
                    ),
                  ),
                  child: const Text(
                    'Noctua Premium',
                    style: TextStyle(
                      color: Color(0xFFF5C518),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            //  Edit Profile Button 
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF3A3A3A), width: 1.5),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 36,
                  vertical: 11,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Edit Profile',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),

            const SizedBox(height: 22),

            //  Stats Row 
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 22),
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: const BoxDecoration(
                border: Border.symmetric(
                  horizontal: BorderSide(color: Color(0xFF242424), width: 1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _StatWidget(value: '827', label: 'Following'),
                  _Divider(),
                  _StatWidget(value: '105', label: 'Followers'),
                  _Divider(),
                  _StatWidget(value: '6', label: 'Playlists'),
                ],
              ),
            ),

            const SizedBox(height: 6),

            //  Menu Items 
            Column(
              children: _menuItems.map((item) {
                return _MenuItem(
                  icon: item['icon'] as IconData,
                  label: item['label'] as String,
                );
              }).toList(),
            ),

            const SizedBox(height: 24),

            //  Sign Out 
            TextButton(
              onPressed: () {},
              child: Text(
                'Sign Out',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),

            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

//  Stat Widget 

class _StatWidget extends StatelessWidget {
  final String value;
  final String label;

  const _StatWidget({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 20,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF888888),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      width: 1,
      color: const Color(0xFF2C2C2C),
    );
  }
}

//  Menu Item Row 

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MenuItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 17),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFF1E1E1E), width: 1),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFF242424),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Icon(
            Icons.chevron_right,
            color: Color(0xFF444444),
            size: 20,
          ),
        ],
      ),
    );
  }
}
