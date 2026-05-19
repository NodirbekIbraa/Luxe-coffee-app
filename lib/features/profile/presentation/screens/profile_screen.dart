import 'package:coffeeshop/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import '../../../auth/presentation/screens/login_screen.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => sl<ProfileBloc>()..add(GetProfileEvent()),
        ),
        BlocProvider(
          create: (_) => sl<AuthBloc>(),
        ),
      ],
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatefulWidget {
  const _ProfileView();

  @override
  State<_ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<_ProfileView> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  bool _isEditing = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Widget _editField(
      String label,
      IconData icon,
      TextEditingController controller, {
        TextInputType? keyboard,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                color: AppColors.grey, fontSize: 12)),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboard,
            style: const TextStyle(color: AppColors.white),
            decoration: InputDecoration(
              prefixIcon:
              Icon(icon, color: AppColors.gold, size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16, vertical: 14),
            ),
          ),
        ),
      ],
    );
  }

  Widget _menuItem(
      IconData icon,
      String title,
      String subtitle, {
        VoidCallback? onTap,
        Color? iconColor,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(
            horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(children: [
          Container(
              width: 38, height: 38,
              decoration: BoxDecoration(
                  color: (iconColor ?? AppColors.gold).withValues(alpha:0.08),
                  borderRadius: BorderRadius.circular(10)),
              child: Icon(icon,
                  color: iconColor ?? AppColors.gold, size: 18)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w500)),
                Text(subtitle,
                    style: const TextStyle(
                        color: AppColors.darkGrey, fontSize: 11)),
              ],
            ),
          ),
          if (onTap != null)
            const Icon(Icons.chevron_right,
                color: AppColors.darkGrey, size: 20),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthUnauthenticated) {
            Navigator.pushAndRemoveUntil(
              context,
              PageRouteBuilder(
                pageBuilder: (_, __, ___) => const LoginScreen(),
                transitionsBuilder: (_, anim, __, child) =>
                    FadeTransition(opacity: anim, child: child),
                transitionDuration: const Duration(milliseconds: 600),
              ),
                  (route) => false,
            );
          }
        },
        child: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is ProfileUpdated) {
              setState(() => _isEditing = false);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Profil saqlandi!'),
                  backgroundColor: AppColors.gold,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            } else if (state is ProfileError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: AppColors.red,
                  behavior: SnackBarBehavior.floating,
                ),
              );
            }
          },
          builder: (context, state) {
            if (state is ProfileLoading) {
              return const Center(
                child: CircularProgressIndicator(
                    color: AppColors.gold),
              );
            }

            final profile = state is ProfileLoaded
                ? state.profile
                : state is ProfileUpdated
                ? state.profile
                : null;

            if (profile != null && _isEditing == false) {
              _nameController.text = profile.fullName ?? '';
              _phoneController.text = profile.phone ?? '';
              _addressController.text = profile.address ?? '';
            }

            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Header
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: const BoxDecoration(
                        color: AppColors.card,
                        border: Border(
                            bottom: BorderSide(color: AppColors.border)),
                      ),
                      child: Column(children: [
                        Stack(children: [
                          Container(
                            width: 90, height: 90,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: AppColors.gold, width: 2),
                              boxShadow: [BoxShadow(
                                  color: AppColors.gold.withValues(alpha:0.2),
                                  blurRadius: 20, spreadRadius: 3)],
                            ),
                            child: ClipOval(
                              child: Container(
                                color: AppColors.border,
                                child: const Icon(Icons.person,
                                    color: AppColors.gold, size: 45),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 0, right: 0,
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => _isEditing = true),
                              child: Container(
                                  width: 28, height: 28,
                                  decoration: BoxDecoration(
                                    color: AppColors.gold,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: AppColors.card, width: 2),
                                  ),
                                  child: const Icon(Icons.edit,
                                      size: 13,
                                      color: AppColors.black)),
                            ),
                          ),
                        ]),
                        const SizedBox(height: 14),

                        Text(
                          profile?.fullName?.isNotEmpty == true
                              ? profile!.fullName!
                              : profile?.email.split('@')[0] ?? '',
                          style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          profile?.email ?? '',
                          style: const TextStyle(
                              color: AppColors.grey, fontSize: 13),
                        ),
                        const SizedBox(height: 16),

                        // Stats
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceAround,
                          children: [
                            _statItem('Gold', 'Member'),
                            Container(
                                width: 1, height: 35,
                                color: AppColors.border),
                            _statItem(
                                profile?.phone?.isNotEmpty == true
                                    ? '✓'
                                    : '—',
                                'Phone'),
                            Container(
                                width: 1, height: 35,
                                color: AppColors.border),
                            _statItem(
                                profile?.address?.isNotEmpty == true
                                    ? '✓'
                                    : '—',
                                'Address'),
                          ],
                        ),
                      ]),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Edit forma
                          if (_isEditing) ...[
                            const Text('EDIT PROFILE',
                                style: TextStyle(
                                    color: AppColors.gold,
                                    fontSize: 11,
                                    letterSpacing: 2,
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 12),

                            _editField('Full Name',
                                Icons.person_outline, _nameController),
                            const SizedBox(height: 12),
                            _editField('Phone Number',
                                Icons.phone_outlined, _phoneController,
                                keyboard: TextInputType.phone),
                            const SizedBox(height: 12),
                            _editField('Address',
                                Icons.location_on_outlined,
                                _addressController),
                            const SizedBox(height: 16),

                            Row(children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () =>
                                      setState(() => _isEditing = false),
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                        color: AppColors.border),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(12)),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                  ),
                                  child: const Text('Cancel',
                                      style: TextStyle(
                                          color: AppColors.white)),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  onPressed: state is ProfileLoading
                                      ? null
                                      : () {
                                    context
                                        .read<ProfileBloc>()
                                        .add(UpdateProfileEvent(
                                      fullName: _nameController
                                          .text.trim(),
                                      phone: _phoneController
                                          .text.trim(),
                                      address: _addressController
                                          .text.trim(),
                                    ));
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.gold,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                        BorderRadius.circular(12)),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 14),
                                    elevation: 0,
                                  ),
                                  child: state is ProfileLoading
                                      ? const SizedBox(
                                      width: 20, height: 20,
                                      child: CircularProgressIndicator(
                                          color: AppColors.black,
                                          strokeWidth: 2))
                                      : const Text('Save',
                                      style: TextStyle(
                                          color: AppColors.black,
                                          fontWeight:
                                          FontWeight.bold)),
                                ),
                              ),
                            ]),
                            const SizedBox(height: 24),
                          ],

                          // Account
                          const Text('ACCOUNT',
                              style: TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 11,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),

                          _menuItem(
                            Icons.person_outline,
                            'Full Name',
                            profile?.fullName?.isNotEmpty == true
                                ? profile!.fullName!
                                : 'Not set',
                            onTap: () =>
                                setState(() => _isEditing = true),
                          ),
                          _menuItem(
                            Icons.phone_outlined,
                            'Phone',
                            profile?.phone?.isNotEmpty == true
                                ? profile!.phone!
                                : 'Not set',
                            onTap: () =>
                                setState(() => _isEditing = true),
                          ),
                          _menuItem(
                            Icons.location_on_outlined,
                            'Address',
                            profile?.address?.isNotEmpty == true
                                ? profile!.address!
                                : 'Not set',
                            onTap: () =>
                                setState(() => _isEditing = true),
                          ),
                          _menuItem(
                            Icons.email_outlined,
                            'Email',
                            profile?.email ?? '',
                          ),

                          const SizedBox(height: 24),

                          // Settings
                          const Text('SETTINGS',
                              style: TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 11,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),

                          _menuItem(Icons.notifications_outlined,
                              'Notifications', 'Push, Email'),
                          _menuItem(Icons.language_outlined,
                              'Language', 'English'),
                          _menuItem(Icons.dark_mode_outlined,
                              'Appearance', 'Dark Mode'),

                          const SizedBox(height: 24),

                          // Support
                          const Text('SUPPORT',
                              style: TextStyle(
                                  color: AppColors.gold,
                                  fontSize: 11,
                                  letterSpacing: 2,
                                  fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),

                          _menuItem(Icons.help_outline,
                              'Help Center', 'FAQ, guides'),
                          _menuItem(Icons.star_outline,
                              'Rate the App', 'Leave a review'),
                          _menuItem(Icons.info_outline,
                              'About', 'Version 1.0.0'),

                          const SizedBox(height: 28),

                          // Logout
                          SizedBox(
                            width: double.infinity, height: 56,
                            child: OutlinedButton.icon(
                              onPressed: () => showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  backgroundColor: AppColors.card,
                                  title: const Text('Log Out',
                                      style: TextStyle(
                                          color: AppColors.white)),
                                  content: const Text(
                                      'Hisobdan chiqmoqchimisiz?',
                                      style: TextStyle(
                                          color: AppColors.grey)),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context),
                                      child: const Text('Bekor',
                                          style: TextStyle(
                                              color: AppColors.grey)),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        context
                                            .read<AuthBloc>()
                                            .add(SignOutEvent());
                                      },
                                      child: const Text('Ha, chiqish',
                                          style: TextStyle(
                                              color: AppColors.red)),
                                    ),
                                  ],
                                ),
                              ),
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(
                                    color: Color(0xFF3A1A1A)),
                                backgroundColor:
                                const Color(0xFF1A0A0A),
                                shape: RoundedRectangleBorder(
                                    borderRadius:
                                    BorderRadius.circular(14)),
                              ),
                              icon: const Icon(Icons.logout,
                                  color: AppColors.red, size: 20),
                              label: const Text('Log Out',
                                  style: TextStyle(
                                      color: AppColors.red,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w500)),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _statItem(String value, String label) {
    return Column(children: [
      Text(value,
          style: const TextStyle(
              color: AppColors.gold,
              fontSize: 18,
              fontWeight: FontWeight.bold)),
      const SizedBox(height: 3),
      Text(label,
          style: const TextStyle(
              color: AppColors.grey, fontSize: 12)),
    ]);
  }
}