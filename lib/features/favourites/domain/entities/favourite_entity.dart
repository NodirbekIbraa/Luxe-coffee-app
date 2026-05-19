import 'package:equatable/equatable.dart';

class FavouriteEntity extends Equatable {
  final int id;
  final String userId;
  final String productName;
  final int productPrice;
  final double productRating;
  final String productImage;
  final String productCategory;

  const FavouriteEntity({
    required this.id,
    required this.userId,
    required this.productName,
    required this.productPrice,
    required this.productRating,
    required this.productImage,
    required this.productCategory,
  });

  @override
  List<Object> get props => [
    id, userId, productName, productPrice,
    productRating, productImage, productCategory
  ];
}