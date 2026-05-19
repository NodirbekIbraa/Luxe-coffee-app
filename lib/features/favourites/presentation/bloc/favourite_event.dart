import 'package:equatable/equatable.dart';

abstract class FavouriteEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetFavouritesEvent extends FavouriteEvent {}

class ToggleFavouriteEvent extends FavouriteEvent {
  final String productName;
  final int productPrice;
  final double productRating;
  final String productImage;
  final String productCategory;

  ToggleFavouriteEvent({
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