import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/social_user.dart';
import '../services/social_repository.dart';
import '../theme/app_colors.dart';
import '../widgets/social_user_tile.dart';
import 'user_profile_screen.dart';

class UserFollowListScreen extends StatefulWidget {
  const UserFollowListScreen({
    super.key,
    required this.userId,
    required this.displayName,
    required this.listType,
  });

  final String userId;
  final String displayName;
  final String listType;

  @override
  State<UserFollowListScreen> createState() => _UserFollowListScreenState();
}

class _UserFollowListScreenState extends State<UserFollowListScreen> {
  final _repository = SocialRepository();
  List<SocialUser> _users = [];
  Object? _error;
  bool _isLoading = true;

  bool get _isFollowers => widget.listType == 'followers';

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });
    try {
      final users = await _repository.getFollowList(
        widget.userId,
        widget.listType,
      );
      if (!mounted) return;
      setState(() {
        _users = users;
        _isLoading = false;
      });
    } on PostgrestException catch (error) {
      debugPrint('Unable to load follow list: ${error.message}');
      _setError(error);
    } catch (error) {
      debugPrint('Unable to load follow list: $error');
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

  void _updateFollowStatus(String userId, bool isFollowing) {
    setState(() {
      _users = _users
          .map(
            (user) => user.id == userId
                ? user.copyWith(
                    isFollowing: isFollowing,
                    followersCount:
                        user.followersCount + (isFollowing ? 1 : -1),
                  )
                : user,
          )
          .toList(growable: false);
    });
  }

  void _openProfile(String userId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UserProfileScreen(userId: userId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final title = _isFollowers ? 'Seguidores' : 'Siguiendo';
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        surfaceTintColor: Colors.transparent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title),
            Text(
              widget.displayName,
              style: const TextStyle(
                color: AppColors.textMuted,
                fontSize: 12,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.accentBlue1),
      );
    }
    if (_error != null) {
      return _FollowListMessage(
        icon: Icons.cloud_off_rounded,
        message: 'No se pudo cargar la lista.',
        action: TextButton(
          onPressed: _loadUsers,
          child: const Text('Reintentar'),
        ),
      );
    }
    if (_users.isEmpty) {
      return _FollowListMessage(
        icon: Icons.people_outline_rounded,
        message: _isFollowers
            ? 'Todavía no tiene seguidores.'
            : 'Todavía no sigue a nadie.',
      );
    }

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
      itemCount: _users.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final user = _users[index];
        return SocialUserTile(
          user: user,
          onTap: () => _openProfile(user.id),
          onFollowChanged: (isFollowing) {
            _updateFollowStatus(user.id, isFollowing);
          },
        );
      },
    );
  }
}

class _FollowListMessage extends StatelessWidget {
  const _FollowListMessage({
    required this.icon,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 44, color: AppColors.textFaded),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textMuted),
            ),
            if (action != null) ...[const SizedBox(height: 8), action!],
          ],
        ),
      ),
    );
  }
}
