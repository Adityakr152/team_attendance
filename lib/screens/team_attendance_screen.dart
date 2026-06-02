import 'package:flutter/material.dart';
import 'package:team_attendance/data/mock_members.dart';
import 'package:team_attendance/widgets/bottom_nav.dart';
import 'package:team_attendance/widgets/check_in_row.dart';
import 'package:team_attendance/widgets/date_nav.dart';
import 'package:team_attendance/widgets/member_card.dart';
import 'package:team_attendance/widgets/project_card.dart';
import 'package:team_attendance/widgets/search_row.dart';
import 'package:team_attendance/widgets/stats_row.dart';
import 'package:team_attendance/widgets/summary_section.dart';
import 'package:team_attendance/widgets/top_bar.dart';

class TeamAttendanceScreen extends StatefulWidget {
  const TeamAttendanceScreen({super.key});

  @override
  State<TeamAttendanceScreen> createState() => _TeamAttendanceScreenState();
}

class _TeamAttendanceScreenState extends State<TeamAttendanceScreen> {
  int _tab = 2;
  bool _listView = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            const TopBar(),
            Expanded(
              child: SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 10),
                    const ProjectCard(),
                    const SizedBox(height: 10),
                    const StatsRow(),
                    const SizedBox(height: 8),
                    DateNav(
                      listView: _listView,
                      onListViewChanged: (val) {
                        setState(() {
                          _listView = val;
                        });
                      },
                    ),
                    const SizedBox(height: 8),
                    const CheckInRow(),
                    const SizedBox(height: 8),
                    const SearchRow(),
                    const SizedBox(height: 10),
                    ...mockMembers.map((m) => MemberCard(member: m)),
                    const SizedBox(height: 12),
                    const SummarySection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNav(
        tabIndex: _tab,
        onTabChanged: (val) {
          setState(() {
            _tab = val;
          });
        },
      ),
    );
  }
}
