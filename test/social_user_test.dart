import 'package:flutter_test/flutter_test.dart';
import 'package:urbex_app_android/models/social_user.dart';

void main() {
  group('SocialUser', () {
    test('parses public profile and follow data from RPC rows', () {
      final user = SocialUser.fromJson({
        'user_id': 'user-123',
        'display_name': 'Exploradora',
        'username': 'explora',
        'avatar_url': 'https://example.com/avatar.jpg',
        'explorer_type': 'Experto',
        'favorite_places': ['Fábricas', 'Bunkers'],
        'frequency': 'Regularmente',
        'group_preference': 'En pareja',
        'motivation': 'Fotografía, Historia',
        'followers_count': 12,
        'following_count': 7,
        'is_following': true,
      });

      expect(user.id, 'user-123');
      expect(user.username, 'explora');
      expect(user.favoritePlaces, ['Fábricas', 'Bunkers']);
      expect(user.followersCount, 12);
      expect(user.followingCount, 7);
      expect(user.isFollowing, isTrue);
    });

    test('rejects malformed RPC rows instead of hiding contract errors', () {
      expect(
        () => SocialUser.fromJson({
          'user_id': 'user-123',
          'display_name': 'Exploradora',
          'favorite_places': ['Fábricas', 42],
        }),
        throwsFormatException,
      );
    });

    test('copies follow changes without dropping profile details', () {
      final user = SocialUser.fromJson({
        'user_id': 'user-123',
        'display_name': 'Exploradora',
        'favorite_places': ['Fábricas'],
        'followers_count': 4,
        'is_following': false,
      });

      final updated = user.copyWith(isFollowing: true, followersCount: 5);

      expect(updated.isFollowing, isTrue);
      expect(updated.followersCount, 5);
      expect(updated.favoritePlaces, ['Fábricas']);
    });
  });
}
