import 'package:flutter/material.dart';

class AmenityChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final double? width;
  const AmenityChip({super.key, required this.icon, required this.label, this.width});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? MediaQuery.of(context).size.width * 0.45,
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF047857)),
          const SizedBox(width: 8),
          Text(label, style: const TextStyle(color: Color(0xFF374151))),
        ],
      ),
    );
  }
}
