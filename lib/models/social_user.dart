class SocialUser {
  const SocialUser({
    required this.id,
    required this.displayName,
    this.username,
    this.avatarUrl,
    this.explorerType,
    this.favoritePlaces = const [],
    this.frequency,
    this.groupPreference,
    this.motivation,
    this.followersCount = 0,
    this.followingCount = 0,
    this.isFollowing = false,
  });

  final String id;
  final String displayName;
  final String? username;
  final String? avatarUrl;
  final String? explorerType;
  final List<String> favoritePlaces;
  final String? frequency;
  final String? groupPreference;
  final String? motivation;
  final int followersCount;
  final int followingCount;
  final bool isFollowing;

  factory SocialUser.fromJson(Map<String, dynamic> json) {
    final id = json['user_id'];
    final displayName = json['display_name'];
    final username = json['username'];
    final avatarUrl = json['avatar_url'];
    final explorerType = json['explorer_type'];
    final favoritePlaces = json['favorite_places'];
    final frequency = json['frequency'];
    final groupPreference = json['group_preference'];
    final motivation = json['motivation'];
    final followersCount = json['followers_count'];
    final followingCount = json['following_count'];
    final isFollowing = json['is_following'];

    if (id is! String || displayName is! String) {
      throw const FormatException('Invalid social user response.');
    }

    if (username != null && username is! String ||
        avatarUrl != null && avatarUrl is! String ||
        explorerType != null && explorerType is! String ||
        frequency != null && frequency is! String ||
        groupPreference != null && groupPreference is! String ||
        motivation != null && motivation is! String ||
        followersCount != null && followersCount is! num ||
        followingCount != null && followingCount is! num ||
        isFollowing != null && isFollowing is! bool ||
        favoritePlaces != null && favoritePlaces is! List) {
      throw const FormatException('Invalid social user response.');
    }

    final places = favoritePlaces == null
        ? const <String>[]
        : favoritePlaces
              .map<String>((place) {
                if (place is! String) {
                  throw const FormatException(
                    'Invalid social user preferences.',
                  );
                }
                return place;
              })
              .toList(growable: false);

    return SocialUser(
      id: id,
      displayName: displayName,
      username: username as String?,
      avatarUrl: avatarUrl as String?,
      explorerType: explorerType as String?,
      favoritePlaces: places,
      frequency: frequency as String?,
      groupPreference: groupPreference as String?,
      motivation: motivation as String?,
      followersCount: (followersCount as num?)?.toInt() ?? 0,
      followingCount: (followingCount as num?)?.toInt() ?? 0,
      isFollowing: isFollowing as bool? ?? false,
    );
  }

  SocialUser copyWith({
    int? followersCount,
    int? followingCount,
    bool? isFollowing,
  }) {
    return SocialUser(
      id: id,
      displayName: displayName,
      username: username,
      avatarUrl: avatarUrl,
      explorerType: explorerType,
      favoritePlaces: favoritePlaces,
      frequency: frequency,
      groupPreference: groupPreference,
      motivation: motivation,
      followersCount: followersCount ?? this.followersCount,
      followingCount: followingCount ?? this.followingCount,
      isFollowing: isFollowing ?? this.isFollowing,
    );
  }
}
