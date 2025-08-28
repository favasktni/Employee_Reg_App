import 'dart:ui';
import 'package:final_project/utils/constant/fonts.dart';
import 'package:flutter/material.dart';

class FrostedGlassIconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final double height;
  final double width;

  const FrostedGlassIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.height = 100,
    this.width = 100,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 1, sigmaY: 10),
          child: Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(25),
              border: Border.all(width: 2, color: Colors.white70),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(.1),
                  blurRadius: 20,
                  offset: const Offset(5, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 30, color: Colors.black),
                const SizedBox(height: 5),
                Text(
                  label,
                  style: const TextStyle(
                      color: Colors.black,
                      fontFamily: AppFonts.appfonts,
                      fontWeight: FontWeight.w600,
                      fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
