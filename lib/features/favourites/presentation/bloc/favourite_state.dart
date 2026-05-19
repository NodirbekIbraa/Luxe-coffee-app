import 'package:equatable/equatable.dart';
import '../../domain/entities/favourite_entity.dart';

abstract class FavouriteState extends Equatable {
  @override
  List<Object?> get props => [];
}

class FavouriteInitial extends FavouriteState {}

class FavouriteLoading extends FavouriteState {}

class FavouriteLoaded extends FavouriteState {
  final List<FavouriteEntity> favourites;
  FavouriteLoaded(this.favourites);

  @override
  List<Object> get props => [favourites];
}

class FavouriteError extends FavouriteState {
  final String message;
  FavouriteError(this.message);

  @override
  List<Object> get props => [message];
}