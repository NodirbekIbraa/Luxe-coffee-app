import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';

class UpdateProfileUseCase
    implements UseCase<ProfileEntity, UpdateProfileParams> {
  final ProfileRepository repository;
  UpdateProfileUseCase(this.repository);

  @override
  Future<Either<Failure, ProfileEntity>> call(UpdateProfileParams params) {
    return repository.updateProfile(
      fullName: params.fullName,
      phone: params.phone,
      address: params.address,
    );
  }
}

class UpdateProfileParams extends Equatable {
  final String fullName;
  final String phone;
  final String address;

  const UpdateProfileParams({
    required this.fullName,
    required this.phone,
    required this.address,
  });

  @override
  List<Object> get props => [fullName, phone, address];
}