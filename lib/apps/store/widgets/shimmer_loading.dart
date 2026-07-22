import 'package:flutter/material.dart';

class ShimmerLoading extends StatelessWidget {
  const ShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.only(top: 60, left: 24, right: 24),
      child: const Center(
        child:
            CircularProgressIndicator(), // Simplified for now, can implement proper shimmer later
      ),
    );
  }
}
