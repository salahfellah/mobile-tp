import 'package:equatable/equatable.dart';

class VaultUser extends Equatable {
  const VaultUser({
    required this.id,
    required this.email,
    required this.role,
    required this.joinDate,
  });

  final String id;
  final String email;
  final String role;
  final DateTime joinDate;

  @override
  List<Object> get props => [id, email, role, joinDate];
}
