import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/usecases/get_products_usecase.dart';
import 'product_event.dart';
import 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final GetProductsUseCase getProducts;

  ProductBloc({required this.getProducts}) : super(ProductInitial()) {
    on<GetProductsEvent>(_onGetProducts);
    on<FilterProductsEvent>(_onFilterProducts);
    on<SearchProductsEvent>(_onSearchProducts);
  }

  Future<void> _onGetProducts(
      GetProductsEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoading());
    final result = await getProducts(NoParams());
    result.fold(
          (failure) => emit(ProductError(failure.message)),
          (products) => emit(ProductLoaded(
        products: products,
        filteredProducts: products,
      )),
    );
  }

  void _onFilterProducts(
      FilterProductsEvent event, Emitter<ProductState> emit) {
    if (state is ProductLoaded) {
      final current = state as ProductLoaded;
      final filtered = event.category == 'All'
          ? current.products
          : current.products
          .where((p) => p.category == event.category)
          .toList();

      emit(current.copyWith(
        filteredProducts: _applySearch(filtered, current.searchQuery),
        selectedCategory: event.category,
      ));
    }
  }

  void _onSearchProducts(
      SearchProductsEvent event, Emitter<ProductState> emit) {
    if (state is ProductLoaded) {
      final current = state as ProductLoaded;
      final categoryFiltered = current.selectedCategory == 'All'
          ? current.products
          : current.products
          .where((p) => p.category == current.selectedCategory)
          .toList();

      emit(current.copyWith(
        filteredProducts: _applySearch(categoryFiltered, event.query),
        searchQuery: event.query,
      ));
    }
  }

  List<ProductEntity> _applySearch(
      List<ProductEntity> products, String query) {
    if (query.isEmpty) return products;
    return products
        .where((p) =>
        p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}