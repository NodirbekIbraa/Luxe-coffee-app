import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetProductsEvent extends ProductEvent {}

class FilterProductsEvent extends ProductEvent {
  final String category;
  FilterProductsEvent(this.category);

  @override
  List<Object> get props => [category];
}

class SearchProductsEvent extends ProductEvent {
  final String query;
  SearchProductsEvent(this.query);

  @override
  List<Object> get props => [query];
}