import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_card.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  bool _showSpotCard = false;
  String _selectedSpotTitle = 'Fábrica Textil Abandonada';
  String _selectedSpotSub = 'A 2.4 km • Dificultad Media';
  IconData _selectedSpotIcon = Icons.factory_rounded;
  Color _selectedSpotColor = AppColors.accentOrange1;

  void _selectSpot(String title, String subtitle, IconData icon, Color color) {
    setState(() {
      _selectedSpotTitle = title;
      _selectedSpotSub = subtitle;
      _selectedSpotIcon = icon;
      _selectedSpotColor = color;
      _showSpotCard = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDarker,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Simulated Map Background (Static image placeholder)
          Image.network(
            'https://images.unsplash.com/photo-1524661135-423995f22d0b?q=80&w=800',
            fit: BoxFit.cover,
            color: Colors.blueGrey.withValues(alpha: 0.4),
            colorBlendMode: BlendMode.modulate,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: Colors.blueGrey[900] ?? Colors.blueGrey,
                child: const Center(
                  child: Icon(Icons.map_outlined, size: 64, color: Colors.grey),
                ),
              );
            },
          ),

          // Top Controls (Search Bar & Filter Chips)
          Positioned(
            top: 50,
            left: 20,
            right: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Search Bar
                GlassCard(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    children: [
                      const Icon(Icons.search_rounded, color: AppColors.textMuted),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: TextField(
                          style: TextStyle(color: Colors.white, fontSize: 14),
                          decoration: InputDecoration(
                            hintText: 'Buscar ciudades, spots o coords...',
                            hintStyle: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 14,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                          ),
                        ),
                      ),
                      const Icon(Icons.mic_rounded, color: AppColors.textMuted, size: 20),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: AppColors.glassFill,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.tune_rounded,
                          size: 18,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),

                // Filters chips row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _MapFilterChip(
                        label: 'Satélite',
                        icon: Icons.terrain_rounded,
                        color: AppColors.accentGreen1,
                      ),
                      const SizedBox(width: 8),
                      _MapFilterChip(
                        label: 'Industrial',
                        icon: null,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 8),
                      _MapFilterChip(
                        label: 'Hospitales',
                        icon: null,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Simulated Map Pins
          Positioned(
            top: 320,
            left: 140,
            child: _MapPin(
              icon: Icons.factory_rounded,
              color: AppColors.accentOrange1,
              size: 40,
              onTap: () => _selectSpot(
                'Fábrica Textil Abandonada',
                'A 2.4 km • Dificultad Media',
                Icons.factory_rounded,
                AppColors.accentOrange1,
              ),
            ),
          ),
          Positioned(
            top: 420,
            right: 130,
            child: _MapPin(
              icon: Icons.local_hospital_rounded,
              color: AppColors.accentRed1,
              size: 32,
              onTap: () => _selectSpot(
                'Hospital Psiquiátrico Sur',
                'A 5.1 km • Peligro Alto',
                Icons.local_hospital_rounded,
                AppColors.accentRed1,
              ),
            ),
          ),
          Positioned(
            top: 270,
            right: 70,
            child: _MapPin(
              icon: Icons.train_rounded,
              color: AppColors.accentGreen1,
              size: 36,
              onTap: () => _selectSpot(
                'Estación de Trenes Olvidada',
                'A 12.8 km • Dificultad Fácil',
                Icons.train_rounded,
                AppColors.accentGreen1,
              ),
            ),
          ),

          // User Location FAB
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            bottom: _showSpotCard ? 275 : 110,
            right: 20,
            child: FloatingActionButton(
              onPressed: () {
                setState(() {
                  _showSpotCard = !_showSpotCard;
                });
              },
              backgroundColor: AppColors.accentBlue1,
              child: const Icon(Icons.my_location_rounded, color: Colors.white),
            ),
          ),

          // Selected Spot Card (Sliding panel)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            bottom: _showSpotCard ? 100 : -250,
            left: 16,
            right: 16,
            child: Container(
              height: 165,
              decoration: BoxDecoration(
                color: AppColors.cardFill,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppColors.cardStroke),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.5),
                    blurRadius: 24,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Card Header: Icon, title, subtitle & close
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: _selectedSpotColor.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          _selectedSpotIcon,
                          color: _selectedSpotColor,
                          size: 18,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _selectedSpotTitle,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _selectedSpotSub,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.4),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded, size: 18),
                        color: Colors.white38,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        onPressed: () => setState(() => _showSpotCard = false),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Card Mid: Image Row
                  Row(
                    children: [
                      _buildImagePreview('https://images.unsplash.com/photo-1542451313-056-b7c8e626645f?w=200'),
                      const SizedBox(width: 8),
                      _buildImagePreview('https://images.unsplash.com/photo-1579781354199-121af2d88fae?w=200'),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Stack(
                            fit: StackFit.loose,
                            children: [
                              Image.network(
                                'https://images.unsplash.com/photo-1509042239860-f550ce710b93?w=200',
                                height: 50,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                              Container(
                                height: 50,
                                color: Colors.black.withValues(alpha: 0.6),
                                alignment: Alignment.center,
                                child: const Text(
                                  '+12 fotos',
                                  style: TextStyle(
                                    color: AppColors.accentBlue1,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Card Bot: Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 38,
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.directions_rounded, color: Colors.white, size: 16),
                                SizedBox(width: 8),
                                Text(
                                  'Ruta segura',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            height: 38,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.08),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.bookmark_rounded, color: Colors.white, size: 16),
                                SizedBox(width: 8),
                                Text(
                                  'Guardar',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePreview(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        url,
        height: 50,
        width: 70,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            height: 50,
            width: 70,
            color: Colors.grey[850],
            child: const Icon(Icons.image, size: 16, color: Colors.white24),
          );
        },
      ),
    );
  }
}

class _MapFilterChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final Color color;

  const _MapFilterChip({required this.label, this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
              fontWeight: icon != null ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _MapPin extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final VoidCallback onTap;

  const _MapPin({
    required this.icon,
    required this.color,
    required this.size,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: size + 10,
            height: size + 10,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2),
              boxShadow: [
                BoxShadow(
                  color: color.withValues(alpha: 0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: size - 12),
          ),
          const SizedBox(height: 4),
          Container(
            width: 8,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(100),
            ),
          ),
        ],
      ),
    );
  }
}
