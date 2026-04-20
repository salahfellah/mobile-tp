import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/student.dart';
import 'attendance_event.dart';
import 'attendance_state.dart';

class AttendanceBloc extends Bloc<AttendanceEvent, AttendanceState> {
  AttendanceBloc() : super(AttendanceState(students: _seedStudents)) {
    on<ToggleAttendance>(_onToggleAttendance);
    on<AddStudent>(_onAddStudent);
  }

  static final List<Student> _seedStudents = <Student>[
    Student(
      id: 'std-01',
      name: 'Sara Benali',
      course: 'Flutter Lab',
      avatarColor: const Color(0xFF4C7CFF),
      sessions: const [true, true, false, true, true],
    ),
    Student(
      id: 'std-02',
      name: 'Yacine Rahal',
      course: 'Flutter Lab',
      avatarColor: const Color(0xFF1DBA88),
      sessions: const [true, false, true, true, false],
    ),
    Student(
      id: 'std-03',
      name: 'Lina Mansouri',
      course: 'Flutter Lab',
      avatarColor: const Color(0xFFFF8C42),
      sessions: const [true, true, true, true, false],
    ),
  ];

  void _onToggleAttendance(
    ToggleAttendance event,
    Emitter<AttendanceState> emit,
  ) {
    final updatedStudents = state.students.map((Student student) {
      if (student.id != event.studentId) {
        return student;
      }

      // Copy the list to preserve immutable BLoC state updates.
      final updatedSessions = List<bool>.from(student.sessions);
      updatedSessions[event.sessionIndex] =
          !updatedSessions[event.sessionIndex];

      return student.copyWith(sessions: updatedSessions);
    }).toList();

    emit(state.copyWith(students: updatedStudents));
  }

  void _onAddStudent(AddStudent event, Emitter<AttendanceState> emit) {
    final palette = <Color>[
      const Color(0xFF4C7CFF),
      const Color(0xFF1DBA88),
      const Color(0xFFFF8C42),
      const Color(0xFF9B5DE5),
      const Color(0xFFE76F51),
    ];
    final random = Random();

    final newStudent = Student(
      id: 'std-${DateTime.now().microsecondsSinceEpoch}',
      name: event.name.trim(),
      course: event.course.trim(),
      avatarColor: palette[random.nextInt(palette.length)],
      sessions: List<bool>.filled(5, false),
    );

    emit(state.copyWith(students: [...state.students, newStudent]));
  }
}
