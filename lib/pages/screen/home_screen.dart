import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:lowkey/pages/ai_chat_page.dart';
import 'package:lowkey/pages/diary_home_page.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:lowkey/pages/screen/health_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final String userName = "Анна";
  final int notesCount = 24;
  final int streakDays = 5;
  final double avgMood = 1.7; // 0..2

  final List<double> weekMood = [1.0, 1.2, 2.0, 1.8, 1.4, 2.0, 1.6];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          decoration: BoxDecoration(),
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverAppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                floating: true,
                pinned: false,
                centerTitle: false,
                title: Text(
                  'home_title'.tr(),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 24,
                    color: Colors.grey.shade800,
                    letterSpacing: -0.5,
                  ),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(LucideIcons.bot, size: 20),
                    color: Colors.grey.shade600,
                    onPressed: () => {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AIChatPage()),
                      ),
                    },
                  ),
                  SizedBox(width: 10),
                  Padding(
                    padding: const EdgeInsets.only(right: 20),
                    child: _buildProfileAvatar(),
                  ),
                  SizedBox(width: 10),
                ],
              ),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const SizedBox(height: 8),
                    _buildGreeting(),
                    const SizedBox(height: 28),
                    _buildStatsRow(),
                    const SizedBox(height: 32),
                    _buildSectionTitle("quick_actions"),
                    const SizedBox(height: 16),
                    _buildQuickActions(),
                    const SizedBox(height: 32),
                    _buildSectionTitle("week_mood_title"),
                    const SizedBox(height: 16),
                    _buildWeekMoodChart(),
                    const SizedBox(height: 32),
                    _buildQuoteCard(),
                    const SizedBox(height: 30),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileAvatar() {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [Colors.green.shade400, Colors.teal.shade300],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Center(
        child: Text(
          "А",
          style: TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "${'hello_greeting'.tr()}$userName",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Colors.grey.shade800,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          children: [
            Flexible(
              child: Text(
                'mood_question'.tr(),
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Icon(
              Icons.wb_sunny_outlined,
              color: Colors.amber.shade600,
              size: 22,
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _buildStatCard(
          icon: Icons.auto_stories_rounded,
          value: notesCount.toString(),
          label: 'notes_label'.tr(),
          color: const Color(0xFF4A90E2),
        ),
        const SizedBox(width: 14),
        _buildStatCard(
          icon: Icons.local_fire_department_rounded,
          value: streakDays.toString(),
          label: 'streak_label'.tr(),
          color: const Color(0xFFF5A623),
        ),
        const SizedBox(width: 14),
        _buildStatCard(
          icon: Icons.sentiment_satisfied_alt_rounded,
          value: _getMoodEmoji(avgMood),
          label: 'average_mood_label'.tr(),
          color: _getMoodColor(avgMood),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String value,
    required String label,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
          border: Border.all(color: Colors.grey.shade100, width: 1),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 26),
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade800,
                height: 1,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String titleKey) {
    return Row(
      children: [
        Expanded(
          child: Text(
            titleKey.tr(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.grey.shade800,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (titleKey == "week_mood_title")
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.calendar_today_rounded,
                  size: 14,
                  color: Colors.grey.shade600,
                ),
                const SizedBox(width: 6),
                Text(
                  'this_week'.tr(),
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        _buildQuickAction(
          icon: Icons.edit_note_rounded,
          label: 'action_note'.tr(),
          color: const Color(0xFF4A90E2),
          onTap: () => {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DiaryHomePage()),
            ),
          },
        ),
        const SizedBox(width: 14),
        _buildQuickAction(
          icon: Icons.mood_rounded,
          label: 'action_mood'.tr(),
          color: const Color(0xFF50C878),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HealthScreen()),
            );
          },
        ),
        const SizedBox(width: 14),
        _buildQuickAction(
          icon: Icons.auto_awesome_rounded,
          label: 'action_task'.tr(),
          color: const Color(0xFF9B59B6),
          onTap: () => _showSnackbar('take_task'.tr()),
        ),
      ],
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          splashColor: color.withOpacity(0.2),
          highlightColor: color.withOpacity(0.1),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(color: Colors.grey.shade100, width: 1),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 28),
                ),
                const SizedBox(height: 10),
                Text(
                  label,
                  style: TextStyle(
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeekMoodChart() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100, width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: weekMood.asMap().entries.map((entry) {
              final index = entry.key;
              final value = entry.value;
              return _buildMoodColumn(index, value);
            }).toList(),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildLegendItem(Colors.red.shade400, 'mood_bad'.tr()),
              const SizedBox(width: 20),
              _buildLegendItem(
                Colors.orange.shade400,
                'mood_normal_legend'.tr(),
              ),
              const SizedBox(width: 20),
              _buildLegendItem(Colors.green.shade400, 'mood_great_legend'.tr()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMoodColumn(int index, double value) {
    final moodLevel = (value / 2.0).clamp(0.0, 1.0);
    final color = _getMoodColor(value);
    final icon = _getMoodIconFromValue(value);
    final weekday = _getWeekday(index);

    return Column(
      children: [
        Text(
          weekday,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 12),
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Container(
              width: 36,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutCubic,
              width: 36,
              height: 100 * moodLevel,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [color.withOpacity(0.9), color],
                ),
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Icon(icon, color: color, size: 22),
      ],
    );
  }

  Widget _buildLegendItem(Color color, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildQuoteCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            const Color(0xFFE8F5E9),
            const Color(0xFFC8E6C9).withOpacity(0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.1),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.format_quote_rounded,
                  color: Color(0xFF2E7D32),
                  size: 24,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.favorite_rounded,
                color: Colors.red.shade200,
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            'silence_is_not_emptiness_it_is_fullness'.tr(),
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade800,
              height: 1.4,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              'quote_author'.tr(),
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF2E7D32),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _getWeekday(int index) {
    const keys = [
      "day_mon",
      "day_tue",
      "day_wed",
      "day_thu",
      "day_fri",
      "day_sat",
      "day_sun",
    ];
    return keys[index % 7].tr();
  }

  IconData _getMoodIconFromValue(double value) {
    if (value < 0.8) return Icons.sentiment_dissatisfied_rounded;
    if (value < 1.5) return Icons.sentiment_neutral_rounded;
    return Icons.sentiment_very_satisfied_rounded;
  }

  Color _getMoodColor(double value) {
    if (value < 0.8) return Colors.red.shade400;
    if (value < 1.5) return Colors.orange.shade400;
    return Colors.green.shade400;
  }

  String _getMoodEmoji(double value) {
    if (value < 0.8) return "😞";
    if (value < 1.5) return "😐";
    return "😊";
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 20),
            const SizedBox(width: 12),
            Text(message),
          ],
        ),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        margin: const EdgeInsets.all(20),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}
