import 'package:flutter/material.dart';
import 'package:clay_containers/clay_containers.dart';
export 'package:clay_containers/clay_containers.dart'; // Export for global usage

class AppClayTheme {
  // Base colors for Claymorphism (usually pastel or soft)
  static const Color baseColor = Color(0xFFE0E5EC); // Light grey-blue
  static const Color primaryColor = Color(0xFF6C63FF); // Soft purple
  static const Color secondaryColor = Color(0xFFFF6584); // Soft red/pink
  static const Color successColor = Color(0xFF388E3C);
  
  static ThemeData get themeData {
    return ThemeData(
      scaffoldBackgroundColor: baseColor,
      primaryColor: primaryColor,
      colorScheme: ColorScheme.fromSwatch().copyWith(
        primary: primaryColor,
        secondary: secondaryColor,
        background: baseColor,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: baseColor,
        elevation: 0,
        titleTextStyle: TextStyle(color: Colors.black87, fontSize: 20, fontWeight: FontWeight.bold),
        iconTheme: IconThemeData(color: Colors.black87),
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: Colors.black87),
      ),
    );
  }
}

class ClayCard extends StatelessWidget {
  final Widget child;
  final double? height;
  final double? width;
  final Color? color;
  final double borderRadius;
  final double depth;
  final double spread;
  final bool emboss;

  const ClayCard({
    super.key,
    required this.child,
    this.height,
    this.width,
    this.color,
    this.borderRadius = 16,
    this.depth = 20,
    this.spread = 6,
    this.emboss = false,
  });

  @override
  Widget build(BuildContext context) {
    return ClayContainer(
      color: color ?? AppClayTheme.baseColor,
      height: height,
      width: width,
      borderRadius: borderRadius,
      depth: depth.toInt(),
      spread: spread,
      emboss: emboss,
      child: child,
    );
  }
}

// Button variant
class ClayButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? color;

  const ClayButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: ClayCard(
        borderRadius: 12,
        color: color ?? AppClayTheme.baseColor,
        depth: 30, // Higher depth for buttons
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          child: Center(
            child: Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color != null ? Colors.white : Colors.black87,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
