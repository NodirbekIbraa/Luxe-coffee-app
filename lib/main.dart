import 'package:coffeeshop/features/favourites/presentation/bloc/favourite_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'injection_container.dart' as di;
import 'features/auth/presentation/screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  // Supabase
  await Supabase.initialize(
    url: 'https://hdvlcyczavfyggtlzxrf.supabase.co',
    anonKey: 'sb_publishable_EpFazP1rpFggbTwwjfr9lw_tVIu2hVm',
  );

  // OneSignal
  OneSignal.initialize("dbf82262-d979-4c78-8b57-666d02fc2c9b");
  OneSignal.Notifications.requestPermission(true);

  // Dependency Injection
  await di.init();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<FavouriteBloc>(
          create: (_) => di.sl<FavouriteBloc>(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Luxe Coffee',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF0A0A0A),
        fontFamily: 'SF Pro Display',
      ),
      home: const SplashScreen(),
    );
  }
}