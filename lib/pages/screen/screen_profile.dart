import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ScreenProfile extends StatefulWidget {
  const ScreenProfile({super.key});

  @override
  State<ScreenProfile> createState() => _ScreenProfileState();
}

class _ScreenProfileState extends State<ScreenProfile> {
  double _currentDiscreteSliderValue = 60;
  final int completedChallenges = 1;
  final int totalChallenges = 4;
  bool isScrolled = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: isScrolled ? Colors.white : Colors.transparent,
          surfaceTintColor: Colors.transparent,
          shape: isScrolled
              ? Border(
                  bottom: BorderSide(color: Colors.grey.shade300, width: 1),
                )
              : null,
          elevation: 0,
          title: Text(
            'nav_profile'.tr(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 24,
              color: Colors.black87,
            ),
          ),
          centerTitle: false,
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 16),
              child: IconButton(
                onPressed: () => {},
                icon: Icon(
                  LucideIcons.settings2,
                  color: Colors.grey.shade700,
                  size: 24,
                ),
              ),
            ),
          ],
        ),
        body: NotificationListener<ScrollNotification>(
          onNotification: (scroll) {
            if (scroll.metrics.pixels > 0 && !isScrolled) {
              setState(() => isScrolled = true);
            } else if (scroll.metrics.pixels == 0 && isScrolled) {
              setState(() => isScrolled = false);
            }
            return true;
          },
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Profile header card
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(24),
                      child: Column(
                        children: [
                          // Avatar with edit button
                          Stack(
                            children: [
                              CircleAvatar(
                                radius: 55,
                                backgroundColor: Color(0xffCFE3D6),
                                child: Icon(
                                  LucideIcons.user,
                                  size: 50,
                                  color: Colors.white,
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Color(0xff6B9B7A),
                                  child: Icon(
                                    LucideIcons.pencil,
                                    size: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 16),
                          Text(
                            "Николай",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          SizedBox(height: 12),
                          // Tags
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _InfoChip(icon: LucideIcons.cake, label: "27 лет"),
                              SizedBox(width: 12),
                              _InfoChip(icon: LucideIcons.user, label: "Интроверт"),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Mood card
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade200,
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xffCFE3D6,
                                  ).withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  LucideIcons.heart,
                                  color: Color(0xff6B9B7A),
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                'how_is_your_mood'.tr(),
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: const Color(0xff6B9B7A),
                              inactiveTrackColor: Colors.grey.shade200,
                              thumbColor: const Color(0xff6B9B7A),
                              overlayColor: const Color(
                                0xff6B9B7A,
                              ).withOpacity(0.2),
                              trackHeight: 6,
                              thumbShape: const RoundSliderThumbShape(
                                enabledThumbRadius: 12,
                              ),
                            ),
                            child: Slider(
                              value: _currentDiscreteSliderValue,
                              max: 100,
                              divisions: 5,
                              label: _getMoodLabel(_currentDiscreteSliderValue),
                              onChanged: (double value) {
                                setState(() {
                                  _currentDiscreteSliderValue = value;
                                });
                              },
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildMoodLabel('mood_no_strength'.tr(), 0, 20),
                              _buildMoodLabel('mood_normal'.tr(), 40, 60),
                              _buildMoodLabel('mood_great'.tr(), 80, 100),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Quiet garden section
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'quiet_garden'.tr(),
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                'view_all_photos'.tr(),
                                style: TextStyle(
                                  color: const Color(0xff6B9B7A),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: _buildGardenImage(
                              "assets/profile/image-1.png",
                              "morning_in_garden".tr(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildGardenImage(
                              "assets/profile/image-2.png",
                              "blooming_garden".tr(),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildGardenImage(
                              "assets/profile/image-3.png",
                              "evening_light".tr(),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                
                // Challenges card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child:  Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              LucideIcons.target,
                              color: Colors.teal,
                              size: 24,
                            ),
                            SizedBox(width: 12),
                            Text(
                              "challenges".tr(),
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16),
                        _ChallengesProgress(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMoodLabel(String text, double minValue, double maxValue) {
    bool isActive =
        _currentDiscreteSliderValue >= minValue &&
        _currentDiscreteSliderValue <= maxValue;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xffCFE3D6) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
          color: isActive ? Colors.white : Colors.grey.shade600,
        ),
      ),
    );
  }

  String _getMoodLabel(double value) {
    if (value <= 20) {
      return 'mood_no_strength'.tr();
    } else if (value <= 60) {
      return 'mood_normal'.tr();
    } else {
      return 'mood_great'.tr();
    }
  }

  Widget _buildGardenImage(String path, String label) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            path,
            height: 120,
            width: double.infinity,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                height: 120,
                color: Colors.grey.shade200,
                child: const Icon(Icons.error),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

// Extracted widgets for better organization
class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xffCFE3D6).withOpacity(0.15),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xff6B9B7A)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xff6B9B7A),
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _ChallengesProgress extends StatelessWidget {
  const _ChallengesProgress();

  @override
  Widget build(BuildContext context) {
    final completedChallenges = 1;
    final totalChallenges = 4;
    
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "$completedChallenges / $totalChallenges ${'completed'.tr()}",
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: LinearProgressIndicator(
                  value: completedChallenges / totalChallenges,
                  backgroundColor: Colors.grey.shade200,
                  color: Colors.teal,
                  minHeight: 10,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        GestureDetector(
          onTap: () {},
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.1),
              borderRadius: BorderRadius.circular(30),
            ),
            child:  Row(
              children: [
                Icon(
                  LucideIcons.leaf,
                  size: 16,
                  color: Colors.teal,
                ),
                SizedBox(width: 4),
                Text(
                  
                  'button_continue'.tr(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.teal,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}