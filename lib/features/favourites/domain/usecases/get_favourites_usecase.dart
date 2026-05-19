import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/favourite_entity.dart';
import '../repositories/favourite_repository.dart';

class GetFavouritesUseCase
    implements UseCase<List<FavouriteEntity>, NoParams> {
  final FavouriteRepository repository;
  GetFavouritesUseCase(this.repository);

  @override
  Future<Either<Failure, List<FavouriteEntity>>> call(NoParams params) {
    return repository.getFavourites();
  }
}