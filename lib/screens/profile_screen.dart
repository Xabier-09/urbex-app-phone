import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../theme/app_colors.dart';
import 's1_welcome_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _displayName = '';
  String _explorerType = '';
  List<String> _favoritePreferences = [];
  bool _isLoading = true;
  bool _isSigningOut = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final user = Supabase.instance.client.auth.currentUser;
      final userId = user?.id;
      final email = user?.email;
      final metadataUsername = user?.userMetadata?['username'] as String?;

      // Set display name from metadata or email
      if (metadataUsername != null && metadataUsername.isNotEmpty) {
        _displayName = metadataUsername;
      } else if (email != null && email.contains('@')) {
        final namePart = email.split('@').first;
        _displayName = namePart[0].toUpperCase() + namePart.substring(1);
      }

      if (userId != null) {
        final profile = await Supabase.instance.client
            .from('user_profiles')
            .select()
            .eq('id', userId)
            .maybeSingle();

        if (profile != null) {
          _explorerType = profile['explorer_type'] as String? ?? '';

          final List<String> prefs = [];

          // Add favorite_places list items
          final favoritePlaces = profile['favorite_places'];
          if (favoritePlaces is List) {
            for (final place in favoritePlaces) {
              if (place is String && place.isNotEmpty) {
                prefs.add(place);
              }
            }
          }

          // Add other profile fields if non-empty
          final frequency = profile['frequency'] as String? ?? '';
          if (frequency.isNotEmpty) prefs.add(frequency);

          final groupPreference = profile['group_preference'] as String? ?? '';
          if (groupPreference.isNotEmpty) prefs.add(groupPreference);

          final motivation = profile['motivation'] as String? ?? '';
          if (motivation.isNotEmpty) prefs.add(motivation);

          _favoritePreferences = prefs;
        }
      }
    } catch (e) {
      // On error, keep defaults
      debugPrint('Error loading profile: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _signOut() async {
    setState(() => _isSigningOut = true);
    try {
      await Supabase.instance.client.auth.signOut();
      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
        (_) => false,
      );
    } on AuthException catch (e) {
      _showSignOutError(e.message);
    } catch (e) {
      _showSignOutError('No se pudo cerrar sesión: $e');
    } finally {
      if (mounted) setState(() => _isSigningOut = false);
    }
  }

  void _showSignOutError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.accentRed1,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppColors.backgroundDark,
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // Banner Image
                  Image.network(
                    'https://images.unsplash.com/photo-1549488344-1f9b8d2bd1f3?w=800',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[800],
                        child: const Center(
                          child: Icon(Icons.image_not_supported),
                        ),
                      );
                    },
                  ),
                  // Dark Gradient Overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          AppColors.backgroundDark.withValues(alpha: 0.8),
                          AppColors.backgroundDark,
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  // User Info Layer
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        // Avatar
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppColors.accentBlue1,
                              width: 3,
                            ),
                          ),
                          child: ClipOval(
                            child: Image.network(
                              'https://images.unsplash.com/photo-1542451313056-b7c8e626645f?w=200',
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey[800] ?? Colors.grey,
                                  child: const Icon(Icons.person),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Name and Rank
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _displayName.isNotEmpty ? _displayName : 'Explorador',
                                style: Theme.of(context).textTheme.displayLarge
                                    ?.copyWith(fontSize: 28),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.local_fire_department_rounded,
                                    color: AppColors.accentOrange1,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    _explorerType.isNotEmpty ? _explorerType.toUpperCase() : 'EXPLORADOR',
                                    style: TextStyle(
                                      color: AppColors.accentOrange1,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1.2,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Text(
                                    '24 spots',
                                    style: TextStyle(
                                      color: AppColors.textMuted,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        // Settings Btn
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: AppColors.cardFill,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.cardStroke),
                          ),
                          child: const Icon(
                            Icons.settings_outlined,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // User Answers / Chips
                  Text(
                    'Tus Preferencias',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 12),
                  _isLoading
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: CircularProgressIndicator(
                              color: AppColors.accentBlue1,
                              strokeWidth: 2,
                            ),
                          ),
                        )
                      : Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _favoritePreferences.isNotEmpty
                              ? _favoritePreferences
                                  .map((label) => _ProfileChip(label: label))
                                  .toList()
                              : [
                                  _ProfileChip(label: 'Lugares Abandonados'),
                                  _ProfileChip(label: 'Fábricas'),
                                  _ProfileChip(label: 'Hospitales'),
                                  _ProfileChip(label: 'Ir en Grupo'),
                                  _ProfileChip(label: 'Fotografía'),
                                ],
                        ),

                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: _isSigningOut ? null : _signOut,
                      icon: _isSigningOut
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.logout_rounded),
                      label: Text(
                        _isSigningOut ? 'Cerrando sesión...' : 'Cerrar sesión',
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.accentRed1,
                        side: const BorderSide(color: AppColors.accentRed1),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Posts grid
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tus Exploraciones',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const Icon(
                        Icons.grid_view_rounded,
                        color: AppColors.textMuted,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Image Grid
          SliverPadding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ).copyWith(bottom: 120),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1518002171953-a080ee817e1f?w=300',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey[800],
                          child: const Icon(Icons.image_not_supported),
                        );
                      },
                    ),
                  );
                },
                childCount: 12, // Dummy count
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileChip extends StatelessWidget {
  final String label;

  const _ProfileChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.glassFill,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.cardStroke),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.textBody,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
