import 'package:flutter/material.dart';

import '../models/social_user.dart';
import '../theme/app_colors.dart';
import 'follow_button.dart';
import 'glass_card.dart';

class SocialUserTile extends StatelessWidget {
  const SocialUserTile({
    super.key,
    required this.user,
    required this.onTap,
    this.onFollowChanged,
  });

  final SocialUser user;
  final VoidCallback onTap;
  final ValueChanged<bool>? onFollowChanged;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      radius: 20,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      _UserAvatar(user: user, size: 46),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              user.displayName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            if (user.username != null) ...[
                              const SizedBox(height: 2),
                              Text(
                                '@${user.username}',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 12,
                                ),
                              ),
                            ] else if (user.explorerType != null &&
                                user.explorerType!.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                user.explorerType!,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: AppColors.textMuted,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          FollowButton(
            userId: user.id,
            isFollowing: user.isFollowing,
            onChanged: onFollowChanged,
          ),
        ],
      ),
    );
  }
}

class _UserAvatar extends StatelessWidget {
  const _UserAvatar({required this.user, required this.size});

  final SocialUser user;
  final double size;

  @override
  Widget build(BuildContext context) {
    final avatarUrl = user.avatarUrl;
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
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
        size: 24,
      ),
    );
  }
}
