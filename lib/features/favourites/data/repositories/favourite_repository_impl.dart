import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/favourite_entity.dart';
import '../../domain/repositories/favourite_repository.dart';
import '../datasources/favourite_remote_datasource.dart';

class FavouriteRepositoryImpl implements FavouriteRepository {
  final FavouriteRemoteDataSource dataSource;
  FavouriteRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, List<FavouriteEntity>>> getFavourites() async {
    try {
      final favourites = await dataSource.getFavourites();
      return Right(favourites);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> toggleFavourite({
    required String productName,
    required int productPrice,
    required double productRating,
    required String productImage,
    required String productCategory,
  }) async {
    try {
      await dataSource.toggleFavourite(
        productName: productName,
        productPrice: productPrice,
        productRating: productRating,
        productImage: productImage,
        productCategory: productCategory,
      );
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}