import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Auth
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/sign_in_usecase.dart';
import 'features/auth/domain/usecases/sign_up_usecase.dart';
import 'features/auth/domain/usecases/sign_out_usecase.dart';
import 'features/auth/domain/usecases/reset_password_usecase.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';

// Products
import 'features/products/data/datasources/product_remote_datasource.dart';
import 'features/products/data/repositories/product_repository_impl.dart';
import 'features/products/domain/repositories/product_repository.dart';
import 'features/products/domain/usecases/get_products_usecase.dart';
import 'features/products/presentation/bloc/product_bloc.dart';

// Orders
import 'features/orders/data/datasources/order_remote_datasource.dart';
import 'features/orders/data/repositories/order_repository_impl.dart';
import 'features/orders/domain/repositories/order_repository.dart';
import 'features/orders/domain/usecases/create_order_usecase.dart';
import 'features/orders/domain/usecases/get_orders_usecase.dart';
import 'features/orders/presentation/bloc/order_bloc.dart';

// Favourites
import 'features/favourites/data/datasources/favourite_remote_datasource.dart';
import 'features/favourites/data/repositories/favourite_repository_impl.dart';
import 'features/favourites/domain/repositories/favourite_repository.dart';
import 'features/favourites/domain/usecases/get_favourites_usecase.dart';
import 'features/favourites/domain/usecases/toggle_favourite_usecase.dart';
import 'features/favourites/presentation/bloc/favourite_bloc.dart';

// Profile
import 'features/profile/data/datasources/profile_remote_datasource.dart';
import 'features/profile/data/repositories/profile_repository_impl.dart';
import 'features/profile/domain/repositories/profile_repository.dart';
import 'features/profile/domain/usecases/get_profile_usecase.dart';
import 'features/profile/domain/usecases/update_profile_usecase.dart';
import 'features/profile/presentation/bloc/profile_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Supabase
  sl.registerLazySingleton(() => Supabase.instance.client);

  // ==================== AUTH ====================
  sl.registerLazySingleton<AuthRemoteDataSource>(
          () => AuthRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<AuthRepository>(
          () => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton(() => SignInUseCase(sl()));
  sl.registerLazySingleton(() => SignUpUseCase(sl()));
  sl.registerLazySingleton(() => SignOutUseCase(sl()));
  sl.registerLazySingleton(() => ResetPasswordUseCase(sl()));
  sl.registerFactory(() => AuthBloc(
    signIn: sl(),
    signUp: sl(),
    signOut: sl(),
    resetPassword: sl(),
  ));

  // ==================== PRODUCTS ====================
  sl.registerLazySingleton<ProductRemoteDataSource>(
          () => ProductRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<ProductRepository>(
          () => ProductRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetProductsUseCase(sl()));
  sl.registerFactory(() => ProductBloc(getProducts: sl()));

  // ==================== ORDERS ====================
  sl.registerLazySingleton<OrderRemoteDataSource>(
          () => OrderRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<OrderRepository>(
          () => OrderRepositoryImpl(sl()));
  sl.registerLazySingleton(() => CreateOrderUseCase(sl()));
  sl.registerLazySingleton(() => GetOrdersUseCase(sl()));
  sl.registerFactory(() => OrderBloc(
    createOrder: sl(),
    getOrders: sl(),
  ));

  // ==================== FAVOURITES ====================
  sl.registerLazySingleton<FavouriteRemoteDataSource>(
          () => FavouriteRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<FavouriteRepository>(
          () => FavouriteRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetFavouritesUseCase(sl()));
  sl.registerLazySingleton(() => ToggleFavouriteUseCase(sl()));
  sl.registerFactory(() => FavouriteBloc(
    getFavourites: sl(),
    toggleFavourite: sl(),
  ));

  // ==================== PROFILE ====================
  sl.registerLazySingleton<ProfileRemoteDataSource>(
          () => ProfileRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<ProfileRepository>(
          () => ProfileRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetProfileUseCase(sl()));
  sl.registerLazySingleton(() => UpdateProfileUseCase(sl()));
  sl.registerFactory(() => ProfileBloc(
    getProfile: sl(),
    updateProfile: sl(),
  ));
}