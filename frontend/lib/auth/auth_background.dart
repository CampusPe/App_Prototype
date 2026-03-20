import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class AuthBackground extends StatelessWidget {
  const AuthBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.shell, AppColors.mint, AppColors.sand],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -80,
            left: -60,
            child: _Orb(color: AppColors.teal.withOpacity(0.12), size: 220),
          ),
          Positioned(
            top: 120,
            right: -90,
            child: _Orb(color: AppColors.coral.withOpacity(0.16), size: 260),
          ),
          Positioned(
            bottom: -100,
            left: 40,
            child: _Orb(color: AppColors.amber.withOpacity(0.18), size: 240),
          ),
        ],
      ),
    );
  }
}

class _Orb extends StatelessWidget {
  final Color color;
  final double size;

  const _Orb({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
