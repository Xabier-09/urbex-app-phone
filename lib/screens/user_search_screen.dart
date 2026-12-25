import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_colors.dart';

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
  List<_SearchUser> _results = [];
  String? _errorMessage;
  bool _isLoading = false;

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
      final response = await Supabase.instance.client
          .rpc('search_registered_users', params: {'search_term': query})
          .timeout(const Duration(seconds: 12));

      final results = _parseResults(response);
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

  List<_SearchUser> _parseResults(Object? response) {
    if (response is! List) {
      throw const FormatException('Unexpected user search response.');
    }

    return response
        .map((row) {
          if (row is! Map) {
            throw const FormatException('Unexpected user search row.');
          }

          final data = Map<String, dynamic>.from(row);
          final displayName = data['display_name'];
          final username = data['username'];
          if (displayName is! String ||
              (username != null && username is! String)) {
            throw const FormatException('Invalid user search result.');
          }

          return _SearchUser(
            displayName: displayName,
            username: username as String?,
          );
        })
        .toList(growable: false);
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
      padding: const EdgeInsets.only(top: 8, bottom: 100),
      itemCount: _results.length,
      separatorBuilder: (_, _) => Divider(
        color: Colors.white.withValues(alpha: 0.06),
        height: 1,
        indent: 76,
      ),
      itemBuilder: (context, index) {
        final user = _results[index];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 4,
          ),
          leading: const CircleAvatar(
            backgroundColor: AppColors.cardFill,
            child: Icon(
              Icons.person_outline_rounded,
              color: AppColors.textMuted,
            ),
          ),
          title: Text(
            user.displayName,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          subtitle: user.username == null
              ? null
              : Text(
                  '@${user.username}',
                  style: const TextStyle(color: AppColors.textMuted),
                ),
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

class _SearchUser {
  const _SearchUser({required this.displayName, this.username});

  final String displayName;
  final String? username;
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
