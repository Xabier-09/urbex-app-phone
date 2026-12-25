import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/social_user.dart';
import '../services/social_repository.dart';
import '../theme/app_colors.dart';
import '../widgets/social_user_tile.dart';
import 'user_profile_screen.dart';

class UserSearchScreen extends StatefulWidget {
  const UserSearchScreen({super.key});

  @override
  State<UserSearchScreen> createState() => _UserSearchScreenState();
}

class _UserSearchScreenState extends State<UserSearchScreen> {
  final _searchController = TextEditingController();
  Timer? _searchDebounce;
  int _requestGeneration = 0;
  String _query = '';
  List<SocialUser> _results = [];
  String? _errorMessage;
  bool _isLoading = false;
  final _repository = SocialRepository();

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    _searchDebounce?.cancel();
    final query = value.trim().replaceFirst(RegExp(r'^@'), '').trim();
    final generation = ++_requestGeneration;

    setState(() {
      _query = query;
      _results = [];
      _errorMessage = null;
      _isLoading = query.length >= 2;
    });

    if (query.length < 2) return;

    _searchDebounce = Timer(const Duration(milliseconds: 350), () {
      unawaited(_searchUsers(query, generation));
    });
  }

  Future<void> _searchUsers(String query, int generation) async {
    try {
      final results = await _repository
          .searchUsers(query)
          .timeout(const Duration(seconds: 12));

      if (!mounted || generation != _requestGeneration) return;

      setState(() {
        _results = results;
        _isLoading = false;
      });
    } on TimeoutException {
      _setSearchError(
        generation,
        'La búsqueda tardó demasiado. Inténtalo de nuevo.',
      );
    } on PostgrestException catch (e) {
      debugPrint('User search failed: ${e.message}');
      _setSearchError(
        generation,
        'No se pudo completar la búsqueda. Inténtalo de nuevo.',
      );
    } catch (e) {
      debugPrint('User search failed: $e');
      _setSearchError(
        generation,
        'No se pudo completar la búsqueda. Inténtalo de nuevo.',
      );
    }
  }

  void _setSearchError(int generation, String message) {
    if (!mounted || generation != _requestGeneration) return;

    setState(() {
      _errorMessage = message;
      _isLoading = false;
    });
  }

  void _retrySearch() {
    final generation = ++_requestGeneration;
    setState(() {
      _errorMessage = null;
      _isLoading = true;
    });
    unawaited(_searchUsers(_query, generation));
  }

  void _openProfile(String userId) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => UserProfileScreen(userId: userId),
      ),
    );
    if (mounted && _query.length >= 2) _retrySearch();
  }

  void _updateFollowStatus(String userId, bool isFollowing) {
    setState(() {
      _results = _results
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

  Widget _buildContent() {
    if (_query.isEmpty) {
      return _SearchMessage(
        icon: Icons.people_outline_rounded,
        message: 'Busca exploradores por nombre o @usuario',
      );
    }

    if (_query.length < 2) {
      return const _SearchMessage(
        icon: Icons.search_rounded,
        message: 'Escribe al menos 2 caracteres para buscar',
      );
    }

    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.accentBlue1),
      );
    }

    if (_errorMessage case final error?) {
      return _SearchMessage(
        icon: Icons.error_outline_rounded,
        message: error,
        action: TextButton(
          onPressed: _retrySearch,
          child: const Text('Reintentar'),
        ),
      );
    }

    if (_results.isEmpty) {
      return _SearchMessage(
        icon: Icons.person_search_rounded,
        message: 'No se encontraron usuarios para "$_query"',
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: _results.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final user = _results[index];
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        elevation: 0,
        title: const Text(
          'Buscar usuarios',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: TextField(
                controller: _searchController,
                autofocus: true,
                textInputAction: TextInputAction.search,
                onChanged: _onSearchChanged,
                decoration: InputDecoration(
                  hintText: 'Nombre o @usuario',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchController.text.isEmpty
                      ? null
                      : IconButton(
                          tooltip: 'Limpiar búsqueda',
                          onPressed: () {
                            _searchController.clear();
                            _onSearchChanged('');
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                  filled: true,
                  fillColor: AppColors.cardFill,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.cardStroke),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.cardStroke),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: AppColors.accentBlue1),
                  ),
                ),
              ),
            ),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }
}

class _SearchMessage extends StatelessWidget {
  const _SearchMessage({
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
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: Colors.white.withValues(alpha: 0.25), size: 48),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.5),
                fontSize: 14,
              ),
            ),
            if (action != null) ...[const SizedBox(height: 8), action!],
          ],
        ),
      ),
    );
  }
}
