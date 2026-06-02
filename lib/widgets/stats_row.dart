import 'package:flutter/material.dart';
import 'package:team_attendance/constants/colors.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  Widget _vDivider() => Container(width: .5, height: 40, color: AppColors.border);

  Widget _statItem(
    IconData icon,
    Color bg,
    Color ic,
    String val,
    String? pct,
    String lbl, {
    bool small = false,
  }) => Expanded(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 26,
          height: 26,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(7),
          ),
          child: Icon(icon, size: 13, color: ic),
        ),
        const SizedBox(height: 3),
        Text(
          val,
          style: TextStyle(
            fontSize: small ? 10 : 12,
            fontWeight: FontWeight.w700,
            color: AppColors.text1,
          ),
          overflow: TextOverflow.ellipsis,
        ),
        if (pct != null)
          Text(
            pct,
            style: const TextStyle(fontSize: 8, color: AppColors.text2),
            overflow: TextOverflow.ellipsis,
          ),
        Text(
          lbl,
          style: const TextStyle(fontSize: 7.5, color: AppColors.text2),
          textAlign: TextAlign.center,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: .5),
      ),
      child: Row(
        children: [
          _statItem(
            Icons.group_outlined,
            AppColors.purpleBg,
            AppColors.purpleMd,
            '18',
            null,
            'Total\nTeam',
          ),
          _vDivider(),
          _statItem(
            Icons.event_available,
            AppColors.greenBg,
            AppColors.greenDk,
            '15',
            '83.3%',
            'Present\nToday',
          ),
          _vDivider(),
          _statItem(
            Icons.person_off_outlined,
            AppColors.amberBg,
            AppColors.amberDk,
            '3',
            '16.7%',
            'Absent\nToday',
          ),
          _vDivider(),
          _statItem(
            Icons.schedule_outlined,
            AppColors.blueBg,
            AppColors.blueDk,
            '2',
            null,
            'On Leave\nToday',
          ),
          _vDivider(),
          _statItem(
            Icons.av_timer,
            AppColors.blueBg,
            AppColors.blueDk,
            '92.6%',
            null,
            'Avg Att\nMonth',
            small: true,
          ),
        ],
      ),
    );
  }
}
