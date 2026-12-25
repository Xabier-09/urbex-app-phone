import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/social_user.dart';
import '../services/social_repository.dart';
import '../theme/app_colors.dart';
import '../widgets/follow_button.dart';
import '../widgets/glass_card.dart';
import 'user_follow_list_screen.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key, required this.userId});

  final String userId;

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  final _repository = SocialRepository();
  SocialUser? _user;
  Object? _error;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final user = await _repository.getPublicProfile(widget.userId);
      if (!mounted) return;
      setState(() {
        _user = user;
        _isLoading = false;
      });
    } on SocialProfileNotFoundException catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error;
        _isLoading = false;
      });
    } on PostgrestException catch (error) {
      debugPrint('Unable to load public profile: ${error.message}');
      _setError(error);
    } catch (error) {
      debugPrint('Unable to load public profile: $error');
      _setError(error);
    }
  }

  void _setError(Object error) {
    if (!mounted) return;
    setState(() {
      _error = error;
      _isLoading = false;
    });
  }

  Future<void> _openFollowList(String listType) async {
    final user = _user;
    if (user == null) return;

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UserFollowListScreen(
          userId: user.id,
          displayName: user.displayName,
          listType: listType,
        ),
      ),
    );
    if (mounted) _loadProfile();
  }

  void _onFollowChanged(bool isFollowing) {
    final user = _user;
    if (user == null) return;
    setState(() {
      _user = user.copyWith(
        isFollowing: isFollowing,
        followersCount: user.followersCount + (isFollowing ? 1 : -1),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = _user;
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.accentBlue1),
            )
          : _error != null || user == null
          ? _ProfileError(
              onRetry: _loadProfile,
              notFound: _error is SocialProfileNotFoundException,
            )
          : _buildProfile(user),
    );
  }

  Widget _buildProfile(SocialUser user) {
    final isOwnProfile =
        Supabase.instance.client.auth.currentUser?.id == user.id;
    final motivations = (user.motivation ?? '')
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty);
    final preferences = [
      ...user.favoritePlaces,
      ...[
        user.frequency,
        user.groupPreference,
      ].whereType<String>().where((value) => value.isNotEmpty),
      ...motivations,
    ];

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          expandedHeight: 205,
          pinned: true,
          backgroundColor: AppColors.backgroundDark,
          surfaceTintColor: Colors.transparent,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF172A49), AppColors.backgroundDark],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 18,
                    right: -30,
                    child: Container(
                      width: 180,
                      height: 180,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.accentBlue1.withValues(alpha: 0.14),
                      ),
                    ),
                  ),
                  const Positioned(
                    left: 22,
                    bottom: 24,
                    child: Text(
                      'PERFIL DE EXPLORADOR',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.8,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Transform.translate(
            offset: const Offset(0, -28),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Hero(
                        tag: 'social-avatar-${user.id}',
                        child: _ProfileAvatar(user: user),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 7),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                user.displayName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.displayLarge
                                    ?.copyWith(fontSize: 23),
                              ),
                              if (user.username != null)
                                Text(
                                  '@${user.username}',
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 14,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  if (user.explorerType case final type?
                      when type.isNotEmpty) ...[
                    _ExplorerBadge(label: type),
                    const SizedBox(height: 18),
                  ],
                  _buildStats(user),
                  if (!isOwnProfile) ...[
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: FollowButton(
                        userId: user.id,
                        isFollowing: user.isFollowing,
                        onChanged: _onFollowChanged,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  Text(
                    'Sobre este explorador',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  GlassCard(
                    radius: 22,
                    child: preferences.isEmpty
                        ? const Text(
                            'Todavía no ha añadido preferencias a su perfil.',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              height: 1.5,
                            ),
                          )
                        : Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: preferences
                                .map((label) => _PreferenceChip(label: label))
                                .toList(growable: false),
                          ),
                  ),
                  const SizedBox(height: 110),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStats(SocialUser user) {
    return GlassCard(
      radius: 22,
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Row(
        children: [
          Expanded(
            child: _ProfileStat(
              count: user.followersCount,
              label: 'seguidores',
              onTap: () => _openFollowList('followers'),
            ),
          ),
          Container(width: 1, height: 36, color: AppColors.cardStroke),
          Expanded(
            child: _ProfileStat(
              count: user.followingCount,
              label: 'siguiendo',
              onTap: () => _openFollowList('following'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({required this.user});

  final SocialUser user;

  @override
  Widget build(BuildContext context) {
    final avatarUrl = user.avatarUrl;
    return Container(
      width: 86,
      height: 86,
      padding: const EdgeInsets.all(3),
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.primaryGradient,
      ),
      child: ClipOval(
        child: avatarUrl == null || avatarUrl.isEmpty
            ? _fallbackAvatar()
            : Image.network(
                avatarUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _fallbackAvatar(),
              ),
      ),
    );
  }

  Widget _fallbackAvatar() {
    return Container(
      color: AppColors.cardFill,
      alignment: Alignment.center,
      child: const Icon(
        Icons.person_rounded,
        color: AppColors.textMuted,
        size: 40,
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({
    required this.count,
    required this.label,
    required this.onTap,
  });

  final int count;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              Text(
                '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExplorerBadge extends StatelessWidget {
  const _ExplorerBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.accentOrange1.withValues(alpha: 0.1),
        border: Border.all(
          color: AppColors.accentOrange1.withValues(alpha: 0.25),
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.explore_rounded,
            color: AppColors.accentOrange1,
            size: 15,
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.accentOrange1,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _PreferenceChip extends StatelessWidget {
  const _PreferenceChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.glassFill,
        border: Border.all(color: AppColors.cardStroke),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        label,
        style: const TextStyle(color: AppColors.textBody, fontSize: 12),
      ),
    );
  }
}

class _ProfileError extends StatelessWidget {
  const _ProfileError({required this.onRetry, required this.notFound});

  final VoidCallback onRetry;
  final bool notFound;

  @override
  Widget build(BuildContext context) {
    final message = notFound
        ? 'Este perfil ya no está disponible.'
        : 'No se pudo cargar el perfil.';
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        surfaceTintColor: Colors.transparent,
        title: const Text('Perfil'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.person_search_rounded,
                color: AppColors.textMuted,
                size: 48,
              ),
              const SizedBox(height: 12),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textBody),
              ),
              if (!notFound) ...[
                const SizedBox(height: 12),
                TextButton(onPressed: onRetry, child: const Text('Reintentar')),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
