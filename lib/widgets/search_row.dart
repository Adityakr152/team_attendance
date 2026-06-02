import 'package:flutter/material.dart';
import 'package:team_attendance/constants/colors.dart';

class SearchRow extends StatelessWidget {
  const SearchRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          // Search bar — full width
          Container(
            height: 38,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: const Color(0xFFE0E0E0), width: .5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: const [
                SizedBox(width: 10),
                Icon(Icons.search, size: 16, color: Color(0xFFAAAAAA)),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'Search team member...',
                    style: TextStyle(fontSize: 12, color: Color(0xFFAAAAAA)),
                  ),
                ),
                Icon(Icons.tune, size: 15, color: Color(0xFFAAAAAA)),
                SizedBox(width: 10),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Buttons row
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {},
                  child: Container(
                    height: 38,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: AppColors.purple, width: 1.5),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.fingerprint, size: 16, color: AppColors.purple),
                        SizedBox(width: 6),
                        Text(
                          'Mark Attendance',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.purple,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 38,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: AppColors.text1,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.download, size: 14, color: Colors.white),
                      SizedBox(width: 5),
                      Text(
                        'Export',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
