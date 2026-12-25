import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/social_user.dart';

class SocialRepository {
  SocialRepository({SupabaseClient? client}) : _client = client;

  final SupabaseClient? _client;

  SupabaseClient get client => _client ?? Supabase.instance.client;

  Future<List<SocialUser>> searchUsers(String query) async {
    final response = await client.rpc(
      'search_registered_users',
      params: {'search_term': query},
    );
    return _parseRows(response);
  }

  Future<SocialUser> getPublicProfile(String userId) async {
    final response = await client.rpc(
      'get_public_user_profile',
      params: {'target_user_id': userId},
    );
    final users = _parseRows(response);
    if (users.isEmpty) {
      throw const SocialProfileNotFoundException();
    }
    return users.single;
  }

  Future<List<SocialUser>> getFollowList(String userId, String listType) async {
    if (listType != 'followers' && listType != 'following') {
      throw ArgumentError.value(listType, 'listType');
    }

    final response = await client.rpc(
      'get_user_follow_list',
      params: {'target_user_id': userId, 'list_type': listType},
    );
    return _parseRows(response);
  }

  Future<void> setFollowing(String userId, {required bool follow}) async {
    final currentUserId = client.auth.currentUser?.id;
    if (currentUserId == null) {
      throw StateError('Debes iniciar sesión para seguir usuarios.');
    }
    if (currentUserId == userId) {
      throw ArgumentError.value(
        userId,
        'userId',
        'No puedes seguirte a ti mismo.',
      );
    }

    final follows = client.from('user_follows');
    if (follow) {
      await follows.upsert(
        {'follower_id': currentUserId, 'following_id': userId},
        onConflict: 'follower_id,following_id',
        ignoreDuplicates: true,
      );
    } else {
      await follows
          .delete()
          .eq('follower_id', currentUserId)
          .eq('following_id', userId);
    }
  }

  List<SocialUser> _parseRows(Object? response) {
    if (response is! List) {
      throw const FormatException('Invalid social response.');
    }

    return response
        .map((row) {
          if (row is! Map) {
            throw const FormatException('Invalid social user row.');
          }
          return SocialUser.fromJson(Map<String, dynamic>.from(row));
        })
        .toList(growable: false);
  }
}

class SocialProfileNotFoundException implements Exception {
  const SocialProfileNotFoundException();
}
