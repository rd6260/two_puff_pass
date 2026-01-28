import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Design Variables - Easy to customize
  static const Color accentColor = Color(0xFFFFB088); // Warm pastel peach
  static const Color backgroundColor = Color(0xFF000000);
  static const Color cardColor = Color(0xFF1A1A1A);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8E8E93);

  // Sutta availability data - Easy to add more items
  static const Map<String, dynamic> suttaAvailability = {
    'Chhoti Adv': {
      'count': 15,
      'icon': Icons.smoking_rooms_rounded,
      'color': 0xFFFFB088,
    },
    'Badi Adv': {
      'count': 10,
      'icon': Icons.smoking_rooms_outlined,
      'color': 0xFFFFB088,
    },
    'Red': {
      'count': 7,
      'icon': Icons.smoking_rooms_rounded,
      'color': 0xFFFFB088,
    },
    'Davidoff': {
      'count': 5,
      'icon': Icons.smoking_rooms_sharp,
      'color': 0xFFFFB088,
    },
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Minimalist Header
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '2 PUFF PASS',
                        style: TextStyle(
                          color: textPrimary,
                          fontSize: 24,
                          fontWeight: FontWeight.w300,
                          letterSpacing: 4,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Welcome back',
                        style: TextStyle(
                          color: textSecondary,
                          fontSize: 12,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: cardColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.notifications_none,
                      color: textPrimary,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),

                    // Stats Overview with Visual Design
                    _buildStatsOverview(),

                    const SizedBox(height: 40),

                    // Sutta Availability - Vertical Scrollable
                    Row(
                      children: [
                        Text(
                          'AVAILABILITY',
                          style: TextStyle(
                            color: textSecondary,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Container(height: 1, color: cardColor)),
                      ],
                    ),
                    const SizedBox(height: 20),

                    ...suttaAvailability.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _buildAvailabilityCard(
                          entry.key,
                          entry.value['count'].toString(),
                          Color(entry.value['color']),
                          entry.value['icon'],
                        ),
                      );
                    }),

                    const SizedBox(height: 40),

                    // Redesigned Leaderboard
                    Row(
                      children: [
                        Text(
                          'LEADERBOARD',
                          style: TextStyle(
                            color: textSecondary,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 2,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Container(height: 1, color: cardColor)),
                      ],
                    ),
                    const SizedBox(height: 20),

                    _buildPodiumLeaderboard(),

                    const SizedBox(height: 20),

                    // Your Position
                    _buildYourPosition(),

                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),

            // Subtle Book Button
            Container(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: accentColor,
                    side: BorderSide(
                      color: accentColor.withValues(alpha: 0.3),
                      width: 1,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'BOOK SUTTA',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 2,
                          color: accentColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(Icons.arrow_forward, size: 18, color: accentColor),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsOverview() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accentColor.withValues(alpha: 0.1), width: 1),
      ),
      child: Column(
        children: [
          // Large centered stat
          Column(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.3),
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        '15',
                        style: TextStyle(
                          color: accentColor,
                          fontSize: 36,
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      Text(
                        'ALL TIME',
                        style: TextStyle(
                          color: textSecondary,
                          fontSize: 9,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          // Grid of smaller stats
          Row(
            children: [
              Expanded(child: _buildStatItem('1', 'TODAY')),
              Container(width: 1, height: 40, color: backgroundColor),
              Expanded(child: _buildStatItem('3', 'WEEK')),
              Container(width: 1, height: 40, color: backgroundColor),
              Expanded(child: _buildStatItem('8', 'MONTH')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            color: textPrimary,
            fontSize: 24,
            fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: textSecondary,
            fontSize: 10,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildAvailabilityCard(
    String title,
    String count,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: 0.15), width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Available',
                  style: TextStyle(
                    color: textSecondary,
                    fontSize: 11,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              count,
              style: TextStyle(
                color: color,
                fontSize: 18,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumLeaderboard() {
    return SizedBox(
      height: 280,
      child: Stack(
        children: [
          // Podium Base
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // 2nd Place
                Expanded(
                  child: _buildPodiumPosition(
                    rank: 2,
                    name: 'CloudChaser',
                    score: '132',
                    height: 100,
                    color: Color(0xFFC0C0C0).withValues(alpha: 0.3),
                  ),
                ),
                const SizedBox(width: 8),
                // 1st Place
                Expanded(
                  child: _buildPodiumPosition(
                    rank: 1,
                    name: 'SmokeKing420',
                    score: '147',
                    height: 140,
                    color: Color(0xFFFFD700).withValues(alpha: 0.3),
                  ),
                ),
                const SizedBox(width: 8),
                // 3rd Place
                Expanded(
                  child: _buildPodiumPosition(
                    rank: 3,
                    name: 'NicotineNinja',
                    score: '118',
                    height: 80,
                    color: Color(0xFFCD7F32).withValues(alpha: 0.3),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPodiumPosition({
    required int rank,
    required String name,
    required String score,
    required double height,
    required Color color,
  }) {
    Color medalColor;
    IconData medalIcon;

    if (rank == 1) {
      medalColor = Color(0xFFFFD700);
      medalIcon = Icons.emoji_events;
    } else if (rank == 2) {
      medalColor = Color(0xFFC0C0C0);
      medalIcon = Icons.workspace_premium;
    } else {
      medalColor = Color(0xFFCD7F32);
      medalIcon = Icons.workspace_premium;
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // Medal Icon
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: cardColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: medalColor.withValues(alpha: 0.5),
              width: 2,
            ),
          ),
          child: Icon(medalIcon, color: medalColor, size: 20),
        ),
        const SizedBox(height: 8),
        // Name
        Text(
          name,
          style: TextStyle(
            color: textPrimary,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        const SizedBox(height: 4),
        // Score
        Text(
          score,
          style: TextStyle(
            color: accentColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        // Podium
        Container(
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            border: Border.all(
              color: medalColor.withValues(alpha: 0.3),
              width: 1,
            ),
          ),
          child: Center(
            child: Text(
              '#$rank',
              style: TextStyle(
                color: medalColor,
                fontSize: 28,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildYourPosition() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '#5',
                style: TextStyle(
                  color: accentColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Your Position',
                  style: TextStyle(
                    color: textSecondary,
                    fontSize: 11,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'You',
                  style: TextStyle(
                    color: textPrimary,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '15',
            style: TextStyle(
              color: accentColor,
              fontSize: 24,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
