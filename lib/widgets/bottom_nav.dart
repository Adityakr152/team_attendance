import 'package:flutter/material.dart';
import 'package:team_attendance/constants/colors.dart';

class BottomNav extends StatelessWidget {
  final int tabIndex;
  final ValueChanged<int> onTabChanged;

  const BottomNav({
    super.key,
    required this.tabIndex,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.grid_view_outlined, Icons.grid_view, 'Dashboard'),
      (Icons.folder_outlined, Icons.folder, 'Projects'),
      (Icons.event_available_outlined, Icons.event_available, 'Attendance'),
      (Icons.group_outlined, Icons.group, 'Team'),
      (Icons.more_horiz, Icons.more_horiz, 'More'),
    ];
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE0E0E0), width: .5)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: List.generate(items.length, (i) {
              final active = i == tabIndex;
              return Expanded(
                child: GestureDetector(
                  onTap: () => onTabChanged(i),
                  behavior: HitTestBehavior.opaque,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        active ? items[i].$2 : items[i].$1,
                        size: 22,
                        color: active ? AppColors.purple : const Color(0xFF888888),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        items[i].$3,
                        style: TextStyle(
                          fontSize: 10,
                          color: active ? AppColors.purple : const Color(0xFF888888),
                          fontWeight: active
                              ? FontWeight.w600
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
