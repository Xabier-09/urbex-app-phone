import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/glass_card.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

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

          // Top Search Bar
          Positioned(
            top: 60,
            left: 20,
            right: 20,
            child: GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  const Icon(Icons.search_rounded, color: AppColors.textMuted),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Buscar lugares, coordenadas...',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 14,
                      ),
                    ),
                  ),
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
          ),

          // Simulated Map Pins
          Positioned(
            top: 300,
            left: 150,
            child: _MapPin(
              icon: Icons.factory_rounded,
              color: AppColors.accentOrange1,
            ),
          ),
          Positioned(
            top: 400,
            right: 120,
            child: _MapPin(
              icon: Icons.local_hospital_rounded,
              color: AppColors.accentRed1,
            ),
          ),
          Positioned(
            top: 250,
            right: 80,
            child: _MapPin(
              icon: Icons.train_rounded,
              color: AppColors.accentGreen1,
            ),
          ),

          // User Location FAB
          Positioned(
            bottom: 110,
            right: 20,
            child: FloatingActionButton(
              onPressed: () {},
              backgroundColor: AppColors.accentBlue1,
              child: const Icon(Icons.my_location_rounded, color: Colors.white),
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

  const _MapPin({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 44,
          height: 44,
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
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        // Simple shadow underneath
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
    );
  }
}
