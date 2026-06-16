import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 16,
                  bottom: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'UrbexApp.',
                      style: Theme.of(
                        context,
                      ).textTheme.displayLarge?.copyWith(fontSize: 24),
                    ),
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: AppColors.cardFill,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.cardStroke),
                      ),
                      child: const Icon(Icons.search_rounded, size: 20),
                    ),
                  ],
                ),
              ),
            ),

            // Stories Row (Horizontal)
            SliverToBoxAdapter(
              child: SizedBox(
                height: 110,
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    _StoryAvatar(
                      name: 'Tu historia',
                      isUser: true,
                      image:
                          'https://images.unsplash.com/photo-1542451313056-b7c8e626645f?w=200',
                    ),
                    const SizedBox(width: 16),
                    _StoryAvatar(
                      name: 'Cris23',
                      isUser: false,
                      hasNew: true,
                      image:
                          'https://images.unsplash.com/photo-1579781354199-121af2d88fae?w=200',
                    ),
                    const SizedBox(width: 16),
                    _StoryAvatar(
                      name: 'URBN_X',
                      isUser: false,
                      hasNew: true,
                      image:
                          'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=200',
                    ),
                    const SizedBox(width: 16),
                    _StoryAvatar(
                      name: 'Ghost',
                      isUser: false,
                      hasNew: false,
                      image:
                          'https://images.unsplash.com/photo-1533282960533-51328aa26818?w=200',
                    ),
                    const SizedBox(width: 16),
                    _StoryAvatar(
                      name: 'Lara',
                      isUser: false,
                      hasNew: false,
                      image:
                          'https://images.unsplash.com/photo-1517522204768-3d120a178ba7?w=200',
                    ),
                  ],
                ),
              ),
            ),

            // Vertical Feed of Posts
            SliverPadding(
              padding: const EdgeInsets.only(top: 10, bottom: 100),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: _PostCard(
                      authorName: 'Paula González',
                      authorInitials: 'PG',
                      timeLocation: 'Hace 2 horas • Madrid',
                      caption: 'Por fin logramos entrar a la sala de calderas de la antigua fábrica. La luz antrando por los ventanales rotos era increíble. 🏭✨',
                      imageUrl: 'https://images.unsplash.com/photo-1565557623262-b51c2513a641?q=80&w=800',
                      likes: '124',
                      comments: '12',
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: _PostCard(
                      authorName: 'Sara Mendez',
                      authorInitials: 'SM',
                      timeLocation: 'Hace 5 horas • Barcelona',
                      caption: 'Ayer visitamos el antiguo sanatorio. El ambiente estaba muy tenso pero las fotos valieron la pena. 📸🏚️',
                      imageUrl: 'https://images.unsplash.com/photo-1579781354199-121af2d88fae?q=80&w=800',
                      likes: '89',
                      comments: '5',
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: _PostCard(
                      authorName: 'Javi Ruiz',
                      authorInitials: 'JR',
                      timeLocation: 'Ayer • Valencia',
                      caption: 'Dejo unas fotos del tren abandonado que encontramos en mitad de la nada. Naturaleza recuperando su espacio 🌿🚂',
                      imageUrl: 'https://images.unsplash.com/photo-1533282960533-51328aa26818?q=80&w=800',
                      likes: '210',
                      comments: '24',
                    ),
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoryAvatar extends StatelessWidget {
  final String name;
  final bool isUser;
  final bool hasNew;
  final String image;

  const _StoryAvatar({
    required this.name,
    required this.isUser,
    this.hasNew = false,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    LinearGradient borderGradient;
    if (isUser) {
      borderGradient = AppColors.primaryGradient;
    } else if (hasNew) {
      borderGradient = AppColors.orangeGradient;
    } else {
      borderGradient = LinearGradient(
        colors: [
          Colors.white.withValues(alpha: 0.1),
          Colors.white.withValues(alpha: 0.1),
        ],
      );
    }

    return Column(
      children: [
        Container(
          width: 72,
          height: 72,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: borderGradient,
          ),
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.backgroundDark,
            ),
            padding: const EdgeInsets.all(2),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(35),
              child: Image.network(
                image,
                fit: BoxFit.cover,
                width: 60,
                height: 60,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 60,
                    height: 60,
                    color: Colors.grey[800] ?? Colors.grey,
                    child: const Icon(Icons.image_not_supported),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: 11,
            fontWeight: hasNew || isUser ? FontWeight.w600 : FontWeight.w400,
            color: hasNew || isUser
                ? Colors.white
                : Colors.white.withValues(alpha: 0.5),
          ),
        ),
      ],
    );
  }
}

class _PostCard extends StatelessWidget {
  final String authorName;
  final String authorInitials;
  final String timeLocation;
  final String caption;
  final String imageUrl;
  final String likes;
  final String comments;

  const _PostCard({
    required this.authorName,
    required this.authorInitials,
    required this.timeLocation,
    required this.caption,
    required this.imageUrl,
    required this.likes,
    required this.comments,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardStroke),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Author Header
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: AppColors.primaryGradient,
                ),
                child: Center(
                  child: Text(
                    authorInitials,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    authorName,
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                  Text(
                    timeLocation,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const Spacer(),
              const Icon(
                Icons.more_horiz_rounded,
                color: AppColors.textMuted,
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Caption
          Text(
            caption,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.4),
          ),
          const SizedBox(height: 12),

          // Image / Video
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: double.infinity,
                  height: 220,
                  color: Colors.grey[800] ?? Colors.grey,
                  child: const Icon(Icons.image_not_supported),
                );
              },
            ),
          ),

          const SizedBox(height: 16),
          // Actions row
          Row(
            children: [
              const Icon(
                Icons.favorite_border_rounded,
                size: 20,
                color: AppColors.textMuted,
              ),
              const SizedBox(width: 6),
              Text(
                likes,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              const SizedBox(width: 20),
              const Icon(
                Icons.chat_bubble_outline_rounded,
                size: 20,
                color: AppColors.textMuted,
              ),
              const SizedBox(width: 6),
              Text(
                comments,
                style: const TextStyle(color: AppColors.textMuted, fontSize: 13),
              ),
              const Spacer(),
              const Icon(
                Icons.bookmark_border_rounded,
                size: 20,
                color: AppColors.textMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

