import 'package:flutter/material.dart';
import 'package:team_attendance/constants/colors.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  Widget _iconCircle(IconData icon, {required VoidCallback onTap}) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          width: 34,
          height: 34,
          decoration: const BoxDecoration(
            color: Color(0xFFF5F5F5),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: AppColors.text3),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _iconCircle(Icons.arrow_back, onTap: () {}),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Team Attendance',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text1,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              _iconCircle(Icons.calendar_today_outlined, onTap: () {}),
              const SizedBox(width: 6),
              _iconCircle(Icons.tune, onTap: () {}),
              const SizedBox(width: 6),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  _iconCircle(Icons.notifications_none, onTap: () {}),
                  Positioned(
                    top: -3,
                    right: -3,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        '12',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),
          const Padding(
            padding: EdgeInsets.only(left: 42),
            child: Text(
              'Track and manage team attendance',
              style: TextStyle(fontSize: 11.5, color: Color(0xFF7B7B8A)),
            ),
          ),
        ],
      ),
    );
  }
}
