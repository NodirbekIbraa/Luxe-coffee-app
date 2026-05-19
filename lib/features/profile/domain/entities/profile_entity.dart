import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  final String id;
  final String? fullName;
  final String? phone;
  final String? address;
  final String? avatarUrl;
  final String role;
  final String email;

  const ProfileEntity({
    required this.id,
    this.fullName,
    this.phone,
    this.address,
    this.avatarUrl,
    this.role = 'user',
    required this.email,
  });

  ProfileEntity copyWith({
    String? fullName,
    String? phone,
    String? address,
    String? avatarUrl,
  }) {
    return ProfileEntity(
      id: id,
      fullName: fullName ?? this.fullName,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role,
      email: email,
    );
  }

  @override
  List<Object?> get props =>
      [id, fullName, phone, address, avatarUrl, role, email];
}