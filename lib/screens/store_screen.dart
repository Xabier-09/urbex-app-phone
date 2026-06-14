import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class StoreScreen extends StatefulWidget {
  const StoreScreen({super.key});

  @override
  State<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends State<StoreScreen> {
  String _selectedFilter = 'Todo';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark,
      body: SafeArea(
        child: Column(
          children: [
            // Header & Search
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 48,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: AppColors.cardFill,
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: AppColors.cardStroke),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search_rounded,
                            color: AppColors.textMuted,
                            size: 20,
                          ),
                          const SizedBox(width: 12),
                          Text(
                            'Buscar equipamiento...',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.cardFill,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.cardStroke),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),

            // Filters Horizontal Scroll
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _FilterChip(label: 'Todo', isSelected: _selectedFilter == 'Todo', onTap: () => setState(() => _selectedFilter = 'Todo')),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'Ropa Táctica', isSelected: _selectedFilter == 'Ropa Táctica', onTap: () => setState(() => _selectedFilter = 'Ropa Táctica')),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'Linternas', isSelected: _selectedFilter == 'Linternas', onTap: () => setState(() => _selectedFilter = 'Linternas')),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'Mascarillas', isSelected: _selectedFilter == 'Mascarillas', onTap: () => setState(() => _selectedFilter = 'Mascarillas')),
                  const SizedBox(width: 8),
                  _FilterChip(label: 'Mochilas', isSelected: _selectedFilter == 'Mochilas', onTap: () => setState(() => _selectedFilter = 'Mochilas')),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Masonry Grid (Faked with two columns)
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(30),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: 10,
                    bottom: 120,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Column 1
                      Expanded(
                        child: Column(
                          children: [
                            _ProductCard(
                              title: 'Chaqueta Reflectante Ghost',
                              price: '\$120.00',
                              imageHeight: 220,
                              image:
                                  'https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=400',
                            ),
                            const SizedBox(height: 16),
                            _ProductCard(
                              title: 'Linterna Tactica 5000lm',
                              price: '\$45.00',
                              imageHeight: 160,
                              image:
                                  'https://images.unsplash.com/photo-1529336953128-a85760f58cb5?w=400',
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
                              title: 'Máscara con Filtro NBQ',
                              price: '\$85.50',
                              imageHeight: 160,
                              image:
                                  'https://images.unsplash.com/photo-1584634731339-252c581abfc5?w=400',
                            ),
                            const SizedBox(height: 16),
                            _ProductCard(
                              title: 'Mochila Impermeable 40L',
                              price: '\$95.00',
                              imageHeight: 240,
                              image:
                                  'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback? onTap;

  const _FilterChip({required this.label, required this.isSelected, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accentBlue1 : AppColors.cardFill,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.transparent : AppColors.cardStroke,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textMuted,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String title;
  final String price;
  final double imageHeight;
  final String image;

  const _ProductCard({
    required this.title,
    required this.price,
    required this.imageHeight,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.cardFill,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.cardStroke),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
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
                      color: Colors.grey[800] ?? Colors.grey,
                      child: const Center(
                        child: Icon(Icons.image_not_supported),
                      ),
                    );
                  },
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: AppColors.backgroundDark.withValues(alpha: 0.6),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.bookmark_border_rounded,
                      color: Colors.white,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Info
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
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 6),
                Text(
                  price,
                  style: const TextStyle(
                    color: AppColors.accentBlue1,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
