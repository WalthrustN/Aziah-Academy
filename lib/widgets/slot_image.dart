import 'package:flutter/material.dart';

/// Shows assets/images/<slot>.png if you've added it, otherwise the emoji.
/// This is how every character, object and background can be swapped
/// for your own pictures without touching the code.
class SlotImage extends StatelessWidget {
  final String? slot;
  final String? emoji;
  final double size;

  const SlotImage({super.key, this.slot, this.emoji, this.size = 64});

  @override
  Widget build(BuildContext context) {
    final fallback = SizedBox(
      width: size,
      height: size,
      child: Center(
        child: FittedBox(
          child: Text(emoji ?? '⭐', style: TextStyle(fontSize: size * 0.75)),
        ),
      ),
    );
    final s = slot;
    if (s == null) return fallback;
    return Image.asset(
      'assets/images/$s.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => fallback,
    );
  }
}

String slug(String name) => name
    .toLowerCase()
    .replaceAll(RegExp(r'[^a-z0-9]+'), '_')
    .replaceAll(RegExp(r'^_+|_+$'), '');
