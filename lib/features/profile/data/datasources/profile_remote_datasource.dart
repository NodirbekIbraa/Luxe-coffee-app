import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/entities/profile_entity.dart';

abstract class ProfileRemoteDataSource {
  Future<ProfileEntity> getProfile();
  Future<ProfileEntity> updateProfile({
    required String fullName,
    required String phone,
    required String address,
  });
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final SupabaseClient client;
  ProfileRemoteDataSourceImpl(this.client);

  @override
  Future<ProfileEntity> getProfile() async {
    final user = client.auth.currentUser;
    if (user == null) throw Exception('User not found');

    final data = await client
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    return ProfileEntity(
      id: user.id,
      fullName: data?['full_name'],
      phone: data?['phone'],
      address: data?['address'],
      avatarUrl: data?['avatar_url'],
      role: data?['role'] ?? 'user',
      email: user.email ?? '',
    );
  }

  @override
  Future<ProfileEntity> updateProfile({
    required String fullName,
    required String phone,
    required String address,
  }) async {
    final user = client.auth.currentUser;
    if (user == null) throw Exception('User not found');

    await client.from('profiles').upsert({
      'id': user.id,
      'full_name': fullName,
      'phone': phone,
      'address': address,
    });

    return getProfile();
  }
}