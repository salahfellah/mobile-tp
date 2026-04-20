import 'package:equatable/equatable.dart';

sealed class AttendanceEvent extends Equatable {
  const AttendanceEvent();

  @override
  List<Object?> get props => [];
}

class ToggleAttendance extends AttendanceEvent {
  const ToggleAttendance({required this.studentId, required this.sessionIndex});

  final String studentId;
  final int sessionIndex;

  @override
  List<Object?> get props => [studentId, sessionIndex];
}

class AddStudent extends AttendanceEvent {
  const AddStudent({required this.name, required this.course});

  final String name;
  final String course;

  @override
  List<Object?> get props => [name, course];
}
