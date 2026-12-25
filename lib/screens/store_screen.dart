import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_card.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundDark,
        elevation: 0,
        title: const Text(
          'Tienda',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 28,
            color: Colors.white,
          ),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_rounded, size: 20),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_rounded, size: 20),
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.cardFill,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(color: AppColors.cardStroke),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.search_rounded,
                      color: Colors.white.withValues(alpha: 0.3),
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Buscar equipo, mapas, guías...',
                          hintStyle: TextStyle(
                            color: Colors.white.withValues(alpha: 0.3),
                            fontSize: 14,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Filters Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  Text(
                    'Filtrar por',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _StoreFilterChip(
                            label: 'Dificultad',
                            icon: Icons.terrain_rounded,
                            color: AppColors.accentOrange1,
                          ),
                          const SizedBox(width: 8),
                          _StoreFilterChip(
                            label: 'Peligro',
                            icon: Icons.warning_rounded,
                            color: AppColors.accentRed1,
                          ),
                          const SizedBox(width: 8),
                          _StoreFilterChip(
                            label: 'Precio',
                            icon: null,
                            color: Colors.white.withValues(alpha: 0.7),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Product Masonry Grid (Simulated with two scrollable columns)
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.only(
                  left: 20,
                  right: 20,
                  top: 8,
                  bottom: 120, // space for bottom nav
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Column 1
                    Expanded(
                      child: Column(
                        children: [
                          _ProductCard(
                            title: 'Chaqueta Táctica Ghost',
                            price: '€ 120.00',
                            imageHeight: 170,
                            image:
                                'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400',
                            isFav: true,
                          ),
                          const SizedBox(height: 16),
                          _ProductCard(
                            title: 'Linterna Pro 5000lm',
                            price: '€ 45.99',
                            imageHeight: 110,
                            image:
                                'https://images.unsplash.com/photo-1529336953128-a85760f58cb5?w=400',
                            isFav: false,
                          ),
                          const SizedBox(height: 16),
                          _ProductCard(
                            title: 'Guantes Anticorte Lvl5',
                            price: '€ 24.50',
                            imageHeight: 140,
                            image:
                                'https://images.unsplash.com/photo-1588854337236-6889d631faa8?w=400',
                            isFav: false,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),

                    // Column 2
                    Expanded(
                      child: Column(
                        children: [
                          _ProductCard(
                            title: 'Pantalón Cargo Urbex',
                            price: '€ 85.50',
                            imageHeight: 130,
                            image:
                                'https://images.unsplash.com/photo-1517462964-21fdcec3f25b?w=400',
                            isFav: false,
                          ),
                          const SizedBox(height: 16),
                          _ProductCard(
                            title: 'Botas Trekking Titan',
                            price: '€ 149.00',
                            imageHeight: 170,
                            image:
                                'https://images.unsplash.com/photo-1520639888713-7851133b1ed0?w=400',
                            isFav: false,
                          ),
                          const SizedBox(height: 16),
                          _ProductCard(
                            title: 'Mochila Explorer 40L',
                            price: '€ 89.90',
                            imageHeight: 120,
                            image:
                                'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
                            isFav: false,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StoreFilterChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color color;

  const _StoreFilterChip({required this.label, this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardStroke),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: color),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (icon != null) ...[
            const SizedBox(width: 4),
            Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: color),
          ],
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String title;
  final String price;
  final double imageHeight;
  final String image;
  final bool isFav;

  const _ProductCard({
    required this.title,
    required this.price,
    required this.imageHeight,
    required this.image,
    required this.isFav,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      width: double.infinity,
      radius: 16,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Stack(
              children: [
                Image.network(
                  image,
                  height: imageHeight,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: imageHeight,
                      color: Colors.grey[850],
                      child: const Center(
                        child: Icon(
                          Icons.image_not_supported,
                          color: Colors.white24,
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isFav
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: isFav ? AppColors.accentRed1 : Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Info Section
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      price,
                      style: const TextStyle(
                        color: AppColors.accentBlue1,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Icon(
                      Icons.add_shopping_cart_rounded,
                      color: Colors.white.withValues(alpha: 0.5),
                      size: 18,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
