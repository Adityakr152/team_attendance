import 'package:flutter/material.dart';
import 'package:team_attendance/constants/colors.dart';
import 'package:team_attendance/models/team_member.dart';

class MemberCard extends StatelessWidget {
  final TeamMember member;

  const MemberCard({
    super.key,
    required this.member,
  });

  Widget _pill(String text, Color bg, Color fg) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: fg),
      overflow: TextOverflow.ellipsis,
    ),
  );

  Widget _timeBox({
    required String label,
    required String? value,
    required Color valueColor,
    required String emptyText,
    required Color emptyColor,
  }) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            color: AppColors.text2,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 3),
        if (value != null) ...[
          Text(
            value,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: valueColor,
            ),
          ),
          Row(
            children: const [
              Icon(Icons.location_on_outlined, size: 8, color: AppColors.text2),
              Text('Site', style: TextStyle(fontSize: 8, color: AppColors.text2)),
            ],
          ),
        ] else
          Text(
            emptyText,
            style: TextStyle(fontSize: 9.5, color: emptyColor, height: 1.3),
            overflow: TextOverflow.ellipsis,
          ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final statusBg = switch (member.status) {
      AttendanceStatus.present => AppColors.greenBg,
      AttendanceStatus.absent => AppColors.redBg,
      AttendanceStatus.halfDay => AppColors.amberBg,
      AttendanceStatus.onLeave => AppColors.blueBg,
    };
    final statusFg = switch (member.status) {
      AttendanceStatus.present => AppColors.greenDk,
      AttendanceStatus.absent => AppColors.redDk,
      AttendanceStatus.halfDay => AppColors.amberDk,
      AttendanceStatus.onLeave => AppColors.blueDk,
    };
    final statusLabel = switch (member.status) {
      AttendanceStatus.present => 'Present',
      AttendanceStatus.absent => 'Absent',
      AttendanceStatus.halfDay => 'Half Day',
      AttendanceStatus.onLeave => 'On Leave',
    };
    final dotColor = switch (member.status) {
      AttendanceStatus.present => AppColors.green,
      AttendanceStatus.absent => AppColors.red,
      AttendanceStatus.halfDay => AppColors.blue,
      AttendanceStatus.onLeave => AppColors.amber,
    };

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: .5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Row 1: avatar · name · empid+role · badge · more ──
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: member.avatarColor,
                    child: Text(
                      member.initials,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: dotColor,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      member.name,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppColors.text1,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      '${member.empId}  •  ${member.role}',
                      style: const TextStyle(fontSize: 9.5, color: AppColors.text2),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              _pill(statusLabel, statusBg, statusFg),
              const SizedBox(width: 4),
              const Text('⋮', style: TextStyle(fontSize: 18, color: AppColors.text2)),
            ],
          ),

          // ── Row 2: time info ──────────────────────────────────
          if (member.leaveType != null) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.blueBg,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    size: 12,
                    color: AppColors.blueDk,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      member.leaveType!,
                      style: const TextStyle(fontSize: 11, color: AppColors.blueDk),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ] else ...[
            const SizedBox(height: 10),
            IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                    child: _timeBox(
                      label: 'Check In',
                      value: member.checkIn,
                      valueColor: AppColors.green,
                      emptyText: 'Yet to\nCheck In',
                      emptyColor: AppColors.red,
                    ),
                  ),
                  const VerticalDivider(width: 1, thickness: .5, color: AppColors.border),
                  Expanded(
                    child: _timeBox(
                      label: 'Check Out',
                      value: member.checkOut,
                      valueColor: AppColors.red,
                      emptyText: member.status == AttendanceStatus.halfDay
                          ? 'Yet to\nCheck Out'
                          : '--',
                      emptyColor: AppColors.text2,
                    ),
                  ),
                  const VerticalDivider(width: 1, thickness: .5, color: AppColors.border),
                  Expanded(
                    child: _timeBox(
                      label: 'Total Hrs',
                      value: (member.totalHrs == null || member.totalHrs == '00h 00m')
                          ? null
                          : member.totalHrs,
                      valueColor: AppColors.text1,
                      emptyText: '00h 00m',
                      emptyColor: AppColors.text2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
