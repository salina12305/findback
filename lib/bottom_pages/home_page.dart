import 'package:findback/widget/item_photo_widget.dart';
import 'package:flutter/material.dart';

enum _ItemStatus { lost, found }

enum _ItemFilter { all, lost, found }

class _HomeItem {
  const _HomeItem({
    required this.title,
    required this.location,
    required this.time,
    required this.imagePath,
    required this.status,
  });

  final String title;
  final String location;
  final String time;
  final String imagePath;
  final _ItemStatus status;
}

const _homeItems = [
  _HomeItem(
    title: 'Black backpack',
    location: 'Block E',
    time: '30 min ago',
    imagePath: 'assets/images/bag.jpg',
    status: _ItemStatus.found,
  ),
  _HomeItem(
    title: 'House keys',
    location: 'Block A',
    time: '1 hr ago',
    imagePath: 'assets/images/key.jpg',
    status: _ItemStatus.lost,
  ),
];

const _brandPurple = Color(0xFF79527F);
const _darkText = Color(0xFF342B38);
const _mutedText = Color(0xFF7D7180);
const _borderColor = Color(0xFFE1D5E4);
const _softPurple = Color(0xFFE8E1E9);

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _searchQuery = '';
  _ItemFilter _selectedFilter = _ItemFilter.all;

  @override
  Widget build(BuildContext context) {
    final query = _searchQuery.trim().toLowerCase();
    final visibleItems = _homeItems.where((item) {
      final matchesFilter =
          _selectedFilter == _ItemFilter.all ||
          (_selectedFilter == _ItemFilter.lost &&
              item.status == _ItemStatus.lost) ||
          (_selectedFilter == _ItemFilter.found &&
              item.status == _ItemStatus.found);
      final matchesSearch =
          query.isEmpty ||
          '${item.title} ${item.location}'.toLowerCase().contains(query);
      return matchesFilter && matchesSearch;
    }).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on_outlined, color: _brandPurple),
              const SizedBox(width: 8),
              const Text(
                'Near you',
                style: TextStyle(
                  color: _mutedText,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 6),
              const Icon(Icons.keyboard_arrow_down_rounded, color: _mutedText),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Welcome back, Salina',
            style: TextStyle(
              color: _darkText,
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Your education community, connected. FindBack also supports workplaces.',
            style: TextStyle(color: _mutedText, fontSize: 16, height: 1.4),
          ),
          const SizedBox(height: 20),
          _buildSearchField(),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: _buildActionCard(
                  icon: Icons.search_rounded,
                  label: 'I lost something',
                  backgroundColor: _brandPurple,
                  foregroundColor: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildActionCard(
                  icon: Icons.add_rounded,
                  label: 'I found something',
                  backgroundColor: _softPurple,
                  foregroundColor: _darkText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Around you',
                style: TextStyle(
                  color: _darkText,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _selectedFilter = _ItemFilter.all;
                  });
                },
                child: const Text(
                  'View all',
                  style: TextStyle(
                    color: _brandPurple,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              _buildFilterChip('All items', _ItemFilter.all),
              const SizedBox(width: 8),
              _buildFilterChip('Lost', _ItemFilter.lost),
              const SizedBox(width: 8),
              _buildFilterChip('Found', _ItemFilter.found),
            ],
          ),
          const SizedBox(height: 16),
          if (visibleItems.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  'No items match your search.',
                  style: TextStyle(color: _mutedText),
                ),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(8),
              itemCount: visibleItems.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              itemBuilder: (context, index) =>
                  _HomeItemCard(item: visibleItems[index]),
            ),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4D8),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.favorite_border_rounded, color: Color(0xFFA66B10)),
                SizedBox(width: 14),
                Expanded(
                  child: Text(
                    'A small act. A happy reunion.',
                    style: TextStyle(
                      color: Color(0xFFA66B10),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Icon(Icons.arrow_forward_rounded, color: Color(0xFFA66B10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        border: Border.all(color: _borderColor, width: 1.4),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.search_rounded, color: _mutedText, size: 26),
          const SizedBox(width: 14),
          Expanded(
            child: TextField(
              onChanged: (value) => setState(() => _searchQuery = value),
              style: const TextStyle(color: _darkText, fontSize: 15),
              decoration: const InputDecoration(
                hintText: 'Search for an item...',
                hintStyle: TextStyle(color: _mutedText, fontSize: 15),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(width: 1, height: 30, color: _borderColor),
          const SizedBox(width: 14),
          const Icon(Icons.tune_rounded, color: _brandPurple, size: 24),
        ],
      ),
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String label,
    required Color backgroundColor,
    required Color foregroundColor,
  }) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: foregroundColor, size: 24),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: foregroundColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, _ItemFilter filter) {
    final isSelected = _selectedFilter == filter;
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: () => setState(() => _selectedFilter = filter),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? _darkText : Colors.white,
          border: Border.all(color: isSelected ? _darkText : _borderColor),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : _mutedText,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _HomeItemCard extends StatelessWidget {
  const _HomeItemCard({required this.item});

  final _HomeItem item;

  @override
  Widget build(BuildContext context) {
    final isFound = item.status == _ItemStatus.found;
    final badgeColor = isFound
        ? const Color(0xFFDDF3EC)
        : const Color(0xFFFFF2D8);
    final badgeTextColor = isFound
        ? const Color(0xFF13795B)
        : const Color(0xFF9B6500);

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: _borderColor),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.35,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 18, 12, 6),
                  child: ItemPhotoWidget(
                    imagePath: item.imagePath,
                    fit: BoxFit.contain,
                  ),
                ),
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: badgeColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isFound ? 'FOUND' : 'LOST',
                      style: TextStyle(
                        color: badgeTextColor,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(11, 9, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: _darkText,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: _mutedText,
                        size: 17,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          item.location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: _mutedText,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.time,
                    style: const TextStyle(color: _mutedText, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
