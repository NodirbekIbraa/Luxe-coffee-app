import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/favourite_entity.dart';

abstract class FavouriteRepository {
  Future<Either<Failure, List<FavouriteEntity>>> getFavourites();
  Future<Either<Failure, void>> toggleFavourite({
    required String productName,
    required int productPrice,
    required double productRating,
    required String productImage,
    required String productCategory,
  });
}