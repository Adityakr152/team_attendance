import 'package:flutter/material.dart';
import 'package:team_attendance/constants/colors.dart';

class DateNav extends StatelessWidget {
  final bool listView;
  final ValueChanged<bool> onListViewChanged;

  const DateNav({
    super.key,
    required this.listView,
    required this.onListViewChanged,
  });

  Widget _squareBtn(IconData icon, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE0E0E0), width: .5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, size: 14, color: AppColors.text3),
    ),
  );

  Widget _toggleBtn(
    IconData icon,
    String lbl,
    bool active,
    VoidCallback onTap,
  ) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: active ? const Color(0xFFAFA9EC) : const Color(0xFFE0E0E0),
          width: .5,
        ),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: active ? AppColors.purple : AppColors.text2),
          const SizedBox(width: 3),
          Text(
            lbl,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              color: active ? AppColors.purple : AppColors.text2,
            ),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          _squareBtn(Icons.chevron_left, () {}),
          const SizedBox(width: 6),
          Expanded(
            child: Container(
              height: 34,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE0E0E0), width: .5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.calendar_today_outlined, size: 12, color: AppColors.text3),
                  SizedBox(width: 5),
                  Flexible(
                    child: Text(
                      '22 May 2026, Thursday',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.text1,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: 3),
                  Icon(Icons.keyboard_arrow_down, size: 13, color: AppColors.text2),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          _squareBtn(Icons.chevron_right, () {}),
          const SizedBox(width: 6),
          _toggleBtn(
            Icons.format_list_bulleted,
            'List',
            listView,
            () => onListViewChanged(true),
          ),
          const SizedBox(width: 5),
          _toggleBtn(
            Icons.calendar_month_outlined,
            'Cal',
            !listView,
            () => onListViewChanged(false),
          ),
        ],
      ),
    );
  }
}
