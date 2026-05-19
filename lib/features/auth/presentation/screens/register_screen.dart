import 'package:coffeeshop/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthBloc>(),
      child: const _RegisterView(),
    );
  }
}

class _RegisterView extends StatefulWidget {
  const _RegisterView();

  @override
  State<_RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<_RegisterView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _obscure = true;
  String? _emailError;
  String? _passwordError;
  String? _confirmError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _register(BuildContext context) {
    setState(() {
      _emailError = Validators.validateEmail(_emailController.text.trim());
      _passwordError = Validators.validatePassword(_passwordController.text.trim());
      _confirmError = _passwordController.text != _confirmController.text
          ? 'Parollar mos kelmaydi'
          : null;
    });

    if (_emailError != null ||
        _passwordError != null ||
        _confirmError != null) {
      return;
    }

    context.read<AuthBloc>().add(SignUpEvent(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    ));
  }

  Widget _field(
      String label,
      String hint,
      IconData icon,
      TextEditingController ctrl,
      String? error, {
        bool isPass = false,
        TextInputType? keyboard,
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
                color: error != null
                    ? Colors.red.withValues(alpha: 0.5)
                    : AppColors.border),
          ),
          child: TextField(
            controller: ctrl,
            obscureText: isPass ? _obscure : false,
            keyboardType: keyboard,
            style: const TextStyle(color: AppColors.white),
            onChanged: (_) => setState(() {
              _emailError = null;
              _passwordError = null;
              _confirmError = null;
            }),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0xFF3A3A3A)),
              prefixIcon: Icon(icon, color: AppColors.gold, size: 20),
              suffixIcon: isPass
                  ? IconButton(
                  icon: Icon(
                      _obscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: AppColors.darkGrey, size: 20),
                  onPressed: () =>
                      setState(() => _obscure = !_obscure))
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 16),
            ),
          ),
        ),
        if (error != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 4),
            child: Text(error,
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
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.border),
            ),
            child: const Icon(Icons.arrow_back,
                color: AppColors.white, size: 18),
          ),
        ),
        title: const Text('Create Account',
            style: TextStyle(
                color: AppColors.white, fontWeight: FontWeight.bold)),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthSignedUp) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Ro\'yxatdan o\'tdingiz! Endi kiring'),
                backgroundColor: AppColors.gold,
                behavior: SnackBarBehavior.floating,
              ),
            );
            Navigator.pop(context);
          } else if (state is AuthError) {
            setState(() => _emailError = state.message);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 70, height: 70,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.card,
                      border: Border.all(color: AppColors.gold, width: 1.5),
                    ),
                    child: const Icon(Icons.coffee,
                        color: AppColors.gold, size: 34),
                  ),
                ),
                const SizedBox(height: 24),
                const Text('Join Us!',
                    style: TextStyle(
                        color: AppColors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                const Text('Create your luxury coffee account',
                    style: TextStyle(
                        color: Color(0xFF666666), fontSize: 14)),
                const SizedBox(height: 36),

                _field('EMAIL', 'your@gmail.com',
                    Icons.email_outlined, _emailController, _emailError,
                    keyboard: TextInputType.emailAddress),
                const SizedBox(height: 20),
                _field('PASSWORD', '••••••••',
                    Icons.lock_outline, _passwordController, _passwordError,
                    isPass: true),
                const SizedBox(height: 20),
                _field('CONFIRM PASSWORD', '••••••••',
                    Icons.lock_outline, _confirmController, _confirmError,
                    isPass: true),
                const SizedBox(height: 36),

                SizedBox(
                  width: double.infinity, height: 58,
                  child: ElevatedButton(
                    onPressed: state is AuthLoading
                        ? null
                        : () => _register(context),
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
                            color: AppColors.black, strokeWidth: 2))
                        : const Text('CREATE ACCOUNT',
                        style: TextStyle(
                            color: AppColors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.5)),
                  ),
                ),
                const SizedBox(height: 24),

                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: RichText(
                      text: const TextSpan(
                        text: "Already have an account?  ",
                        style: TextStyle(
                            color: AppColors.darkGrey, fontSize: 14),
                        children: [
                          TextSpan(
                              text: 'Sign In',
                              style: TextStyle(
                                  color: AppColors.gold,
                                  fontWeight: FontWeight.bold))
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}