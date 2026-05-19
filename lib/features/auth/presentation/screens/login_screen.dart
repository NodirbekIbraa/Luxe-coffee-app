import 'package:coffeeshop/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../products/presentation/screens/home_screen.dart';
import 'register_screen.dart';
import 'forgot_password_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthBloc>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView>
    with SingleTickerProviderStateMixin {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscure = true;
  String? _emailError;
  String? _passwordError;
  late AnimationController _ctrl;
  late Animation<Offset> _slideAnim;
  late Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 900));
    _slideAnim =
        Tween<Offset>(begin: const Offset(0, 0.25), end: Offset.zero)
            .animate(CurvedAnimation(
            parent: _ctrl, curve: Curves.easeOutCubic));
    _fadeAnim = Tween<double>(begin: 0, end: 1)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeIn));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signIn(BuildContext context) {
    setState(() {
      _emailError = Validators.validateEmail(_emailController.text.trim());
      _passwordError = Validators.validatePassword(_passwordController.text.trim());
    });

    if (_emailError != null || _passwordError != null) return;

    context.read<AuthBloc>().add(SignInEvent(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    ));
  }

  Widget _inputField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool isPassword = false,
    TextInputType? keyboardType,
    String? errorText,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                color: AppColors.gold,
                fontSize: 11,
                letterSpacing: 2,
                fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: errorText != null
                  ? Colors.red.withValues(alpha:0.5)
                  : AppColors.border,
            ),
          ),
          child: TextField(
            controller: controller,
            obscureText: isPassword ? _obscure : false,
            keyboardType: keyboardType,
            style: const TextStyle(color: AppColors.white, fontSize: 15),
            onChanged: (_) => setState(() {
              _emailError = null;
              _passwordError = null;
            }),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                  color: Color(0xFF3A3A3A), fontSize: 14),
              prefixIcon: Icon(icon, color: AppColors.gold, size: 20),
              suffixIcon: isPassword
                  ? IconButton(
                icon: Icon(
                    _obscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: AppColors.darkGrey,
                    size: 20),
                onPressed: () =>
                    setState(() => _obscure = !_obscure),
              )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
            ),
          ),
        ),
        if (errorText != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Text(errorText,
                style: const TextStyle(
                    color: AppColors.red, fontSize: 12)),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const HomeScreen(),
                transitionsBuilder: (_, anim, __, child) =>
                    FadeTransition(opacity: anim, child: child),
                transitionDuration: const Duration(milliseconds: 600),
              ),
            );
          } else if (state is AuthError) {
            setState(() => _passwordError = state.message);
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              Positioned(top: -80, right: -80,
                  child: Container(width: 250, height: 250,
                      decoration: BoxDecoration(shape: BoxShape.circle,
                          color: AppColors.gold.withValues(alpha: 0.07)))),
              Positioned(top: -40, right: -40,
                  child: Container(width: 150, height: 150,
                      decoration: BoxDecoration(shape: BoxShape.circle,
                          color: AppColors.gold.withValues(alpha: 0.1)))),
              Positioned(bottom: -100, left: -100,
                  child: Container(width: 300, height: 300,
                      decoration: BoxDecoration(shape: BoxShape.circle,
                          color: AppColors.gold.withValues(alpha: 0.05)))),

              SafeArea(
                child: SingleChildScrollView(
                  child: FadeTransition(
                    opacity: _fadeAnim,
                    child: SlideTransition(
                      position: _slideAnim,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 50),
                            Center(
                              child: Container(
                                width: 75, height: 75,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.card,
                                  border: Border.all(
                                      color: AppColors.gold, width: 1.5),
                                  boxShadow: [BoxShadow(
                                      color: AppColors.gold.withValues(alpha: 0.15),
                                      blurRadius: 20, spreadRadius: 2)],
                                ),
                                child: const Icon(Icons.coffee,
                                    color: AppColors.gold, size: 36),
                              ),
                            ),
                            const SizedBox(height: 36),
                            const Text('Welcome\nBack',
                                style: TextStyle(
                                    color: AppColors.white,
                                    fontSize: 40,
                                    fontWeight: FontWeight.bold,
                                    height: 1.15)),
                            const SizedBox(height: 8),
                            const Text(
                                'Sign in to continue your luxury experience',
                                style: TextStyle(
                                    color: Color(0xFF666666), fontSize: 14)),
                            const SizedBox(height: 44),

                            _inputField(
                              label: 'EMAIL',
                              hint: 'your@gmail.com',
                              icon: Icons.email_outlined,
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              errorText: _emailError,
                            ),
                            const SizedBox(height: 20),
                            _inputField(
                              label: 'PASSWORD',
                              hint: '••••••••',
                              icon: Icons.lock_outline,
                              controller: _passwordController,
                              isPassword: true,
                              errorText: _passwordError,
                            ),
                            const SizedBox(height: 12),

                            Align(
                              alignment: Alignment.centerRight,
                              child: GestureDetector(
                                onTap: () => Navigator.push(context,
                                    MaterialPageRoute(builder: (_) =>
                                    const ForgotPasswordScreen())),
                                child: Text('Forgot Password?',
                                    style: TextStyle(
                                        color: AppColors.gold.withValues(alpha: 0.8),
                                        fontSize: 13)),
                              ),
                            ),
                            const SizedBox(height: 36),

                            SizedBox(
                              width: double.infinity, height: 58,
                              child: ElevatedButton(
                                onPressed: state is AuthLoading
                                    ? null
                                    : () => _signIn(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.gold,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14)),
                                  elevation: 0,
                                ),
                                child: state is AuthLoading
                                    ? const SizedBox(
                                    width: 24, height: 24,
                                    child: CircularProgressIndicator(
                                        color: AppColors.black,
                                        strokeWidth: 2))
                                    : const Text('SIGN IN',
                                    style: TextStyle(
                                        color: AppColors.black,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 2)),
                              ),
                            ),
                            const SizedBox(height: 24),

                            const Row(children: [
                              Expanded(child: Divider(color: AppColors.border)),
                              Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 14),
                                  child: Text('or',
                                      style: TextStyle(
                                          color: AppColors.darkGrey,
                                          fontSize: 13))),
                              Expanded(child: Divider(color: AppColors.border)),
                            ]),
                            const SizedBox(height: 24),

                            SizedBox(
                              width: double.infinity, height: 58,
                              child: OutlinedButton.icon(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: AppColors.border),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14)),
                                ),
                                icon: const Icon(Icons.g_mobiledata,
                                    color: AppColors.gold, size: 26),
                                label: const Text('Continue with Google',
                                    style: TextStyle(
                                        color: AppColors.white, fontSize: 14)),
                              ),
                            ),
                            const SizedBox(height: 28),

                            Center(
                              child: GestureDetector(
                                onTap: () => Navigator.push(context,
                                    MaterialPageRoute(builder: (_) =>
                                    const RegisterScreen())),
                                child: RichText(
                                  text: const TextSpan(
                                    text: "Don't have an account?  ",
                                    style: TextStyle(
                                        color: AppColors.darkGrey,
                                        fontSize: 14),
                                    children: [
                                      TextSpan(
                                          text: 'Sign Up',
                                          style: TextStyle(
                                              color: AppColors.gold,
                                              fontWeight: FontWeight.bold))
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}