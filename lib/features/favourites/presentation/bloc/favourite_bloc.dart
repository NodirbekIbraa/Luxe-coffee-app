import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_favourites_usecase.dart';
import '../../domain/usecases/toggle_favourite_usecase.dart';
import 'favourite_event.dart';
import 'favourite_state.dart';

class FavouriteBloc extends Bloc<FavouriteEvent, FavouriteState> {
  final GetFavouritesUseCase getFavourites;
  final ToggleFavouriteUseCase toggleFavourite;

  FavouriteBloc({
    required this.getFavourites,
    required this.toggleFavourite,
  }) : super(FavouriteInitial()) {
    on<GetFavouritesEvent>(_onGetFavourites);
    on<ToggleFavouriteEvent>(_onToggleFavourite);
  }

  Future<void> _onGetFavourites(
      GetFavouritesEvent event, Emitter<FavouriteState> emit) async {
    emit(FavouriteLoading());
    final result = await getFavourites(NoParams());
    result.fold(
          (failure) => emit(FavouriteError(failure.message)),
          (favourites) => emit(FavouriteLoaded(favourites)),
    );
  }

  Future<void> _onToggleFavourite(
      ToggleFavouriteEvent event, Emitter<FavouriteState> emit) async {
    final result = await toggleFavourite(ToggleFavouriteParams(
      productName: event.productName,
      productPrice: event.productPrice,
      productRating: event.productRating,
      productImage: event.productImage,
      productCategory: event.productCategory,
    ));
    result.fold(
          (failure) => emit(FavouriteError(failure.message)),
          (_) => add(GetFavouritesEvent()),
    );
  }
}