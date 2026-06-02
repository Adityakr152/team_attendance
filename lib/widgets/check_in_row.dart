import 'package:flutter/material.dart';
import 'package:team_attendance/constants/colors.dart';

class CheckInRow extends StatelessWidget {
  const CheckInRow({super.key});

  Widget _ciCard(IconData icon, Color bg, Color ic, String num, String lbl) =>
      Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 9),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border, width: .5),
          ),
          child: Column(
            children: [
              Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 14, color: ic),
              ),
              const SizedBox(height: 4),
              Text(
                num,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: AppColors.text1,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                lbl,
                style: const TextStyle(fontSize: 8, color: AppColors.text2),
                textAlign: TextAlign.center,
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
          _ciCard(
            Icons.check_circle_outline,
            AppColors.greenBg,
            AppColors.greenDk,
            '15',
            'Check In\nToday',
          ),
          const SizedBox(width: 6),
          _ciCard(
            Icons.cancel_outlined,
            AppColors.redBg,
            AppColors.redDk,
            '10',
            'Check Out\nToday',
          ),
          const SizedBox(width: 6),
          _ciCard(
            Icons.pending_outlined,
            AppColors.amberBg,
            AppColors.amberDk,
            '3',
            'Yet to\nCheck In',
          ),
          const SizedBox(width: 6),
          _ciCard(
            Icons.watch_later_outlined,
            AppColors.blueBg,
            AppColors.blueDk,
            '5',
            'Yet to\nCheck Out',
          ),
        ],
      ),
    );
  }
}
