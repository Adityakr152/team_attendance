import 'package:flutter/material.dart';

enum AttendanceStatus { present, absent, halfDay, onLeave }

class TeamMember {
  final String name, empId, role, initials;
  final String? checkIn, checkOut, totalHrs, leaveType;
  final AttendanceStatus status;
  final Color avatarColor;

  const TeamMember({
    required this.name,
    required this.empId,
    required this.role,
    required this.initials,
    required this.avatarColor,
    required this.status,
    this.checkIn,
    this.checkOut,
    this.totalHrs,
    this.leaveType,
  });
}
