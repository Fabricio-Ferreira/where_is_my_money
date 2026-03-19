import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String fullName;
  final String email;
  final String? avatarUrl;
  final String planType;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ProfileEntity({
    required this.id,
    required this.fullName,
    required this.email,
    this.avatarUrl,
    required this.planType,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isPro => planType == 'pro';

  @override
  List<Object?> get props => [
        id,
        fullName,
        email,
        avatarUrl,
        planType,
      ];
}
