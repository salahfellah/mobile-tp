import 'package:equatable/equatable.dart';

import '../models/student.dart';

class AttendanceState extends Equatable {
  const AttendanceState({required this.students});

  final List<Student> students;

  double get classAverage {
    if (students.isEmpty) {
      return 0;
    }

    final totalRatio = students.fold<double>(
      0,
      (double sum, Student student) => sum + student.attendanceRatio,
    );
    return totalRatio / students.length;
  }

  int get totalPresentSessions => students.fold<int>(
    0,
    (int sum, Student student) =>
        sum + student.sessions.where((bool status) => status).length,
  );

  int get totalSessions => students.fold<int>(
    0,
    (int sum, Student student) => sum + student.sessions.length,
  );

  AttendanceState copyWith({List<Student>? students}) {
    return AttendanceState(students: students ?? this.students);
  }

  @override
  List<Object> get props => [students];
}
