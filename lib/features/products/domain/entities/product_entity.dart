import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int id;
  final String name;
  final int price;
  final double rating;
  final String tag;
  final String image;
  final String category;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.price,
    required this.rating,
    required this.tag,
    required this.image,
    required this.category,
  });

  @override
  List<Object> get props => [id, name, price, rating, tag, image, category];
}