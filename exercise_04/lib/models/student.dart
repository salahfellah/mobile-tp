import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Student extends Equatable {
  const Student({
    required this.id,
    required this.name,
    required this.course,
    required this.avatarColor,
    required this.sessions,
  });

  final String id;
  final String name;
  final String course;
  final Color avatarColor;
  final List<bool> sessions;

  double get attendanceRatio =>
      sessions.where((bool status) => status).length / sessions.length;

  Student copyWith({
    String? id,
    String? name,
    String? course,
    Color? avatarColor,
    List<bool>? sessions,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      course: course ?? this.course,
      avatarColor: avatarColor ?? this.avatarColor,
      sessions: sessions ?? this.sessions,
    );
  }

  @override
  List<Object> get props => [id, name, course, avatarColor, sessions];
}
