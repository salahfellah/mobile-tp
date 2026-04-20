import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/attendance_bloc.dart';
import '../bloc/attendance_event.dart';
import '../bloc/attendance_state.dart';
import '../widgets/add_student_sheet.dart';
import '../widgets/statistics_bar.dart';
import '../widgets/student_card.dart';

class AttendanceScreen extends StatelessWidget {
  const AttendanceScreen({super.key});

  Future<void> _showAddStudentSheet(BuildContext context) async {
    final result = await showModalBottomSheet<AddStudentFormResult>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const AddStudentSheet(),
    );

    if (result == null) {
      return;
    }

    if (!context.mounted) {
      return;
    }

    context.read<AttendanceBloc>().add(
      AddStudent(name: result.name, course: result.course),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Attendance')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddStudentSheet(context),
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: const Text('Add Student'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: BlocBuilder<AttendanceBloc, AttendanceState>(
            builder: (BuildContext context, AttendanceState state) {
              return Column(
                children: [
                  StatisticsBar(state: state),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.separated(
                      itemCount: state.students.length,
                      itemBuilder: (BuildContext context, int index) {
                        final student = state.students[index];

                        return StudentCard(
                          student: student,
                          onSessionTap: (int sessionIndex) {
                            context.read<AttendanceBloc>().add(
                              ToggleAttendance(
                                studentId: student.id,
                                sessionIndex: sessionIndex,
                              ),
                            );
                          },
                        );
                      },
                      separatorBuilder: (_, _) => const SizedBox(height: 14),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
