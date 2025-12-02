import 'package:flutter/material.dart';

class ItemCategory extends StatelessWidget {
  final String title;
  final String image;
  final Color color;

  const ItemCategory({
    super.key,
    required this.title,
    required this.image,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Image.asset(
              'assets/icons/$image',
              color: Colors.white,
              height: 40,
            ),
          ),

          const SizedBox(height: 5),

          // ⭐ THIS WAS YOUR ISSUE — FIXED
          Text(
            title,                      // <-- using the passed title
            style: const TextStyle(
              fontWeight: FontWeight.w300,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
