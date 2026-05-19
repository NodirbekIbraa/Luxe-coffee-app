import 'package:equatable/equatable.dart';

abstract class ProfileEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetProfileEvent extends ProfileEvent {}

class UpdateProfileEvent extends ProfileEvent {
  final String fullName;
  final String phone;
  final String address;

  UpdateProfileEvent({
    required this.fullName,
    required this.phone,
    required this.address,
  });

  @override
  List<Object> get props => [fullName, phone, address];
}