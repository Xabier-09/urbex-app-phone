import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../services/social_repository.dart';
import '../theme/app_colors.dart';

class FollowButton extends StatefulWidget {
  const FollowButton({
    super.key,
    required this.userId,
    required this.isFollowing,
    this.onChanged,
  });

  final String userId;
  final bool isFollowing;
  final ValueChanged<bool>? onChanged;

  @override
  State<FollowButton> createState() => _FollowButtonState();
}

class _FollowButtonState extends State<FollowButton> {
  late bool _isFollowing = widget.isFollowing;
  bool _isLoading = false;

  @override
  void didUpdateWidget(covariant FollowButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isFollowing != widget.isFollowing) {
      _isFollowing = widget.isFollowing;
    }
  }

  Future<void> _toggleFollow() async {
    if (_isLoading) return;

    final nextValue = !_isFollowing;
    setState(() => _isLoading = true);
    try {
      await SocialRepository().setFollowing(widget.userId, follow: nextValue);
      if (!mounted) return;
      HapticFeedback.selectionClick();
      setState(() {
        _isFollowing = nextValue;
        _isLoading = false;
      });
      widget.onChanged?.call(nextValue);
    } catch (error) {
      debugPrint('Unable to update follow status: $error');
      if (!mounted) return;
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'No se pudo actualizar el seguimiento. Inténtalo de nuevo.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final label = _isFollowing ? 'Siguiendo' : 'Seguir';
    return SizedBox(
      height: 40,
      child: FilledButton(
        onPressed: _isLoading ? null : _toggleFollow,
        style: FilledButton.styleFrom(
          backgroundColor: _isFollowing
              ? AppColors.glassFill
              : AppColors.accentBlue1,
          foregroundColor: Colors.white,
          side: BorderSide(
            color: _isFollowing ? AppColors.cardStroke : Colors.transparent,
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: const StadiumBorder(),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          switchInCurve: Curves.easeOutBack,
          switchOutCurve: Curves.easeIn,
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: ScaleTransition(scale: animation, child: child),
          ),
          child: _isLoading
              ? const SizedBox(
                  key: ValueKey('loading'),
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : Row(
                  key: ValueKey(label),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _isFollowing
                          ? Icons.check_rounded
                          : Icons.person_add_alt_1_rounded,
                      size: 16,
                    ),
                    const SizedBox(width: 6),
                    Text(label),
                  ],
                ),
        ),
      ),
    );
  }
}
