import 'package:flutter/material.dart';

class BottomNavBar extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  final List<bool> _hoveredItems = List<bool>.filled(4, false);

  static const Color _primaryBlue = Color(0xFF1769D2);
  static const Color _lightBlue = Color(0xFFEAF3FF);
  static const Color _inactiveColor = Color(0xFF64748B);

  static const List<_NavigationItem> _items = [
    _NavigationItem(label: 'Dashboard', icon: Icons.dashboard_rounded),
    _NavigationItem(label: 'Students', icon: Icons.school_rounded),
    _NavigationItem(label: 'Departments', icon: Icons.apartment_rounded),
    _NavigationItem(label: 'Profile', icon: Icons.person_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.blueGrey.shade50)),
          boxShadow: [
            BoxShadow(
              color: Colors.blueGrey.withOpacity(0.07),
              blurRadius: 14,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: Row(
          children: List.generate(_items.length, (index) {
            final isSelected = widget.currentIndex == index;
            final isHovered = _hoveredItems[index];
            final itemColor = isSelected || isHovered
                ? _primaryBlue
                : _inactiveColor;

            return Expanded(
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                onEnter: (_) => _setHovered(index, true),
                onExit: (_) => _setHovered(index, false),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => widget.onTap(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOut,
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? _lightBlue
                            : isHovered
                                ? const Color(0xFFF4F8FF)
                                : Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(_items[index].icon, size: 23, color: itemColor),
                          const SizedBox(height: 4),
                          Text(
                            _items[index].label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: itemColor,
                              fontSize: 11,
                              fontWeight: isSelected
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  void _setHovered(int index, bool value) {
    if (_hoveredItems[index] == value) return;
    setState(() => _hoveredItems[index] = value);
  }
}

class _NavigationItem {
  final String label;
  final IconData icon;

  const _NavigationItem({required this.label, required this.icon});
}
