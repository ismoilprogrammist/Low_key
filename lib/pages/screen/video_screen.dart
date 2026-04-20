import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:lowkey/models/video_item.dart' show VideoItem, videos;

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int selectedFilter = 0;

  final List<String> filterKeys = [
    'filter_all',
    'category_recommended',
    'category_cozy',
  ];

  late final List<VideoItem> videoList = videos;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: filterKeys.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildFilterBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: filterKeys.map((f) => _buildVideoGrid(f)).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'meditations'.tr(),
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF2D3E2F),
              letterSpacing: -0.5,
            ),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.grey.shade100,
            ),
            child: Icon(
              Icons.search_rounded,
              color: Colors.grey.shade700,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: SizedBox(
        height: 44,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: filterKeys.length,
          separatorBuilder: (_, _) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final isSelected = selectedFilter == index;
            return _FilterChip(
              labelKey: filterKeys[index],
              isSelected: isSelected,
              onTap: () {
                setState(() => selectedFilter = index);
                _tabController.animateTo(index);
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildVideoGrid(String filterKey) {
    final filteredVideos = filterKey == 'filter_all'
        ? videoList
        : videoList.where((v) => v.categoryKey == filterKey).toList();

    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85, // Увеличен до 0.85
      ),
      itemCount: filteredVideos.length,
      itemBuilder: (context, index) => _buildVideoCard(filteredVideos[index]),
    );
  }

  Widget _buildVideoCard(VideoItem video) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
            child: Container(
              height: 100, // уменьшено
              width: double.infinity,
              color: video.bgColor,
              child: video.imageAsset != null
                  ? Image.asset(
                      video.imageAsset!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _buildEmojiPlaceholder(video),
                    )
                  : _buildEmojiPlaceholder(video),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(color: Colors.grey.shade200, blurRadius: 6),
                        ],
                      ),
                      child: const Icon(
                        Icons.headphones_rounded,
                        size: 14,
                        color: Color(0xFF6B8E6B),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        video.titleKey.tr(),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          height: 1.2,
                          color: Color(0xFF2D3E2F),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.play_circle_outline_rounded,
                      size: 11,
                      color: Color(0xFF8BA888),
                    ),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        video.viewsKey.tr(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF8BA888),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: video.bgColor.withOpacity(0.8),
                  ),
                  child: Text(
                    video.categoryKey.tr(),
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2D3E2F).withOpacity(0.7),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmojiPlaceholder(VideoItem video) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(video.emoji, style: const TextStyle(fontSize: 56)),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.9),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
            ],
          ),
          child: const Icon(
            Icons.play_circle_filled_rounded,
            size: 36,
            color: Color(0xFF6B8E6B),
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String labelKey;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.labelKey,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(30),
        splashColor: const Color(0xFF6B8E6B).withOpacity(0.1),
        highlightColor: const Color(0xFF6B8E6B).withOpacity(0.05),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: isSelected ? const Color(0xFF6B8E6B) : Colors.white,
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: const Color(0xFF6B8E6B).withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
            border: isSelected
                ? null
                : Border.all(color: Colors.grey.shade200, width: 1.5),
          ),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 200),
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : Colors.grey.shade600,
            ),
            child: Text(labelKey.tr()),
          ),
        ),
      ),
    );
  }
}
