import 'package:coffeeshop/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<AuthBloc>(),
      child: const _ForgotPasswordView(),
    );
  }
}

class _ForgotPasswordView extends StatefulWidget {
  const _ForgotPasswordView();

  @override
  State<_ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<_ForgotPasswordView> {
  final _emailController = TextEditingController();
  String? _emailError;
  bool _codeSent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _sendReset(BuildContext context) {
    setState(() {
      _emailError = Validators.validateEmail(_emailController.text.trim());
    });
    if (_emailError != null) return;

    context.read<AuthBloc>().add(
        ResetPasswordEvent(email: _emailController.text.trim()));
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
        title: const Text('Forgot Password',
            style: TextStyle(
                color: AppColors.white, fontWeight: FontWeight.bold)),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthPasswordResetSent) {
            setState(() => _codeSent = true);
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
                    width: 80, height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.card,
                      border: Border.all(color: AppColors.gold, width: 1.5),
                    ),
                    child: Icon(
                        _codeSent
                            ? Icons.mark_email_read_outlined
                            : Icons.lock_reset,
                        color: AppColors.gold, size: 36),
                  ),
                ),
                const SizedBox(height: 28),

                Text(
                    _codeSent ? 'Check Your Email' : 'Reset Password',
                    style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(
                    _codeSent
                        ? 'We sent a reset link to ${_emailController.text}'
                        : 'Enter your email to receive a reset link',
                    style: const TextStyle(
                        color: Color(0xFF666666), fontSize: 14)),
                const SizedBox(height: 36),

                if (!_codeSent) ...[
                  const Text('EMAIL',
                      style: TextStyle(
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
                          color: _emailError != null
                              ? Colors.red.withValues(alpha: 0.5)
                              : AppColors.border),
                    ),
                    child: TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(color: AppColors.white),
                      onChanged: (_) =>
                          setState(() => _emailError = null),
                      decoration: const InputDecoration(
                        hintText: 'your@gmail.com',
                        hintStyle: TextStyle(color: Color(0xFF3A3A3A)),
                        prefixIcon: Icon(Icons.email_outlined,
                            color: AppColors.gold, size: 20),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 16, vertical: 16),
                      ),
                    ),
                  ),
                  if (_emailError != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6, left: 4),
                      child: Text(_emailError!,
                          style: const TextStyle(
                              color: AppColors.red, fontSize: 12)),
                    ),
                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity, height: 58,
                    child: ElevatedButton(
                      onPressed: state is AuthLoading
                          ? null
                          : () => _sendReset(context),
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
                          : const Text('SEND RESET LINK',
                          style: TextStyle(
                              color: AppColors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5)),
                    ),
                  ),
                ],

                if (_codeSent) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                          color: AppColors.gold.withValues(alpha: 0.3)),
                    ),
                    child: const Row(children: [
                      Icon(Icons.check_circle,
                          color: AppColors.gold, size: 20),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Reset link sent! Check your email inbox.',
                          style: TextStyle(
                              color: AppColors.white, fontSize: 14),
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity, height: 58,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.gold,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                      child: const Text('BACK TO LOGIN',
                          style: TextStyle(
                              color: AppColors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5)),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}