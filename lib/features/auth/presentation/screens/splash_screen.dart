import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../products/presentation/screens/home_screen.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fadeAnim;
  late Animation<double> _scaleAnim;
  late Animation<double> _progressAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2000));
    _fadeAnim = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _ctrl,
            curve: const Interval(0, 0.5, curve: Curves.easeIn)));
    _scaleAnim = Tween<double>(begin: 0.6, end: 1).animate(
        CurvedAnimation(parent: _ctrl,
            curve: const Interval(0, 0.6, curve: Curves.easeOutBack)));
    _progressAnim = Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(parent: _ctrl,
            curve: const Interval(0.4, 1, curve: Curves.easeInOut)));
    _ctrl.forward();

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) _navigate();
    });
  }

  void _navigate() {
    final user = Supabase.instance.client.auth.currentUser;
    if (mounted) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) =>
          user != null ? const HomeScreen() : const LoginScreen(),
          transitionsBuilder: (_, anim, __, child) =>
              FadeTransition(opacity: anim, child: child),
          transitionDuration: const Duration(milliseconds: 700),
        ),
      );
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned(top: -100, right: -100,
              child: Container(width: 300, height: 300,
                  decoration: BoxDecoration(shape: BoxShape.circle,
                      color: AppColors.gold.withValues(alpha: 0.05)))),
          Positioned(bottom: -150, left: -100,
              child: Container(width: 400, height: 400,
                  decoration: BoxDecoration(shape: BoxShape.circle,
                      color: AppColors.gold.withValues(alpha: 0.04)))),

          Center(
            child: FadeTransition(
              opacity: _fadeAnim,
              child: ScaleTransition(
                scale: _scaleAnim,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 110, height: 110,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.card,
                        border: Border.all(
                            color: AppColors.gold, width: 1.5),
                        boxShadow: [BoxShadow(
                            color: AppColors.gold.withValues(alpha: 0.2),
                            blurRadius: 30, spreadRadius: 5)],
                      ),
                      child: const Icon(Icons.coffee,
                          color: AppColors.gold, size: 50),
                    ),
                    const SizedBox(height: 28),
                    const Text('LUXE COFFEE',
                        style: TextStyle(
                            color: AppColors.gold,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 8)),
                    const SizedBox(height: 8),
                    const Text('Premium Experience',
                        style: TextStyle(
                            color: Color(0xFF666666),
                            fontSize: 13,
                            letterSpacing: 4)),
                    const SizedBox(height: 70),
                    SizedBox(
                      width: 140,
                      child: AnimatedBuilder(
                        animation: _progressAnim,
                        builder: (context, child) =>
                            LinearProgressIndicator(
                              value: _progressAnim.value,
                              backgroundColor: AppColors.border,
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.gold),
                              minHeight: 2,
                            ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('Loading...',
                        style: TextStyle(
                            color: AppColors.darkGrey,
                            fontSize: 11,
                            letterSpacing: 2)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}