import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/favourite_repository.dart';

class ToggleFavouriteUseCase implements UseCase<void, ToggleFavouriteParams> {
  final FavouriteRepository repository;
  ToggleFavouriteUseCase(this.repository);

  @override
  Future<Either<Failure, void>> call(ToggleFavouriteParams params) {
    return repository.toggleFavourite(
      productName: params.productName,
      productPrice: params.productPrice,
      productRating: params.productRating,
      productImage: params.productImage,
      productCategory: params.productCategory,
    );
  }
}

class ToggleFavouriteParams extends Equatable {
  final String productName;
  final int productPrice;
  final double productRating;
  final String productImage;
  final String productCategory;

  const ToggleFavouriteParams({
    required this.productName,
    required this.productPrice,
    required this.productRating,
    required this.productImage,
    required this.productCategory,
  });

  @override
  List<Object> get props => [
    productName, productPrice, productRating,
    productImage, productCategory
  ];
}