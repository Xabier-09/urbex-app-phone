import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class LiquidGlassNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;

  const LiquidGlassNav({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 20, // To give a floating effect
      left: 16,
      right: 16,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(35),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
          child: Container(
            height: 70,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: AppColors.glassFill,
              borderRadius: BorderRadius.circular(35),
              border: Border.all(color: AppColors.cardStroke, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 40,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildNavItem(0, Icons.home_rounded, 'CASA'),
                _buildNavItem(1, Icons.chat_bubble_rounded, 'CHATS'),
                _buildNavItem(2, Icons.map_rounded, 'MAPA'),
                _buildNavItem(3, Icons.storefront_rounded, 'TIENDA'),
                _buildNavItem(4, Icons.person_rounded, 'PERFIL'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () => onItemSelected(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 65,
        height: 62,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(31),
          gradient: isSelected ? AppColors.primaryGradient : null,
          border: isSelected
              ? Border.all(
                  color: Colors.white.withValues(alpha: 0.25),
                  width: 1,
                )
              : null,
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppColors.accentBlue1.withValues(alpha: 0.33),
                    blurRadius: 12,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 22,
              color: isSelected
                  ? Colors.white
                  : Colors.white.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                color: isSelected
                    ? Colors.white
                    : Colors.white.withValues(alpha: 0.3),
                letterSpacing: 0.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
