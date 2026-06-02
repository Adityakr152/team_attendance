import 'package:flutter/material.dart';
import 'package:team_attendance/constants/colors.dart';
import 'package:team_attendance/widgets/donut_painter.dart';

class SummarySection extends StatelessWidget {
  const SummarySection({super.key});

  Widget _leg(Color c, String lbl, String count, String pct) => Row(
    children: [
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(color: c, shape: BoxShape.circle),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          lbl,
          style: const TextStyle(fontSize: 11, color: AppColors.text3),
          overflow: TextOverflow.ellipsis,
        ),
      ),
      Text(
        '$count ($pct)',
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: AppColors.text1,
        ),
      ),
    ],
  );

  Widget _qaBtn(IconData icon, Color bg, Color ic, String lbl) => Expanded(
    child: GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F7F7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: .5),
        ),
        child: Column(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: ic),
            ),
            const SizedBox(height: 6),
            Text(
              lbl,
              style: const TextStyle(
                fontSize: 9.5,
                color: AppColors.text3,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          // ── Donut card ──
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border, width: .5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Today's Summary",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text1,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    // Donut
                    CustomPaint(
                      size: const Size(90, 90),
                      painter: DonutPainter(),
                    ),
                    const SizedBox(width: 20),
                    // Legend
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _leg(AppColors.green, 'Present', '15', '83.3%'),
                          const SizedBox(height: 8),
                          _leg(AppColors.red, 'Absent', '3', '16.7%'),
                          const SizedBox(height: 8),
                          _leg(AppColors.blue, 'On Leave', '2', '11.1%'),
                          const SizedBox(height: 8),
                          _leg(AppColors.amber, 'Half Day', '2', '11.1%'),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // ── Quick Actions card ──
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.border, width: .5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Quick Actions',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.text1,
                  ),
                ),
                const SizedBox(height: 12),
                // 3 action buttons
                Row(
                  children: [
                    _qaBtn(
                      Icons.fingerprint,
                      AppColors.purpleBg,
                      AppColors.purpleMd,
                      'Mark\nAttendance',
                    ),
                    const SizedBox(width: 10),
                    _qaBtn(
                      Icons.person_add_outlined,
                      AppColors.greenBg,
                      AppColors.greenDk,
                      'Add\nMember',
                    ),
                    const SizedBox(width: 10),
                    _qaBtn(
                      Icons.calendar_month_outlined,
                      AppColors.amberBg,
                      AppColors.amberDk,
                      'Attendance\nRules',
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // Attendance report button
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F0F0),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.bar_chart, size: 16, color: AppColors.text3),
                        SizedBox(width: 8),
                        Text(
                          'Attendance Report',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.text1,
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.chevron_right, size: 16, color: AppColors.text2),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Info note
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Icon(Icons.info_outline, size: 13, color: AppColors.text2),
                      SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Attendance is based on site location. Please ensure GPS is ON while marking attendance.',
                          style: TextStyle(
                            fontSize: 9,
                            color: AppColors.text2,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
