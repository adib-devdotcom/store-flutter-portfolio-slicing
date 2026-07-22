import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import '../models/product.dart';

class FeaturedCarousel extends StatelessWidget {
  const FeaturedCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Featured',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Text(
                'See All',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 250,
          child: GestureDetector(
            onHorizontalDragEnd: (details) {
              final total = controller.featuredProducts.length;
              if (total < 2) return;
              if (details.primaryVelocity == null) return;
              if (details.primaryVelocity! < -50) {
                controller.activeIndex.value =
                    (controller.activeIndex.value + 1) % total;
              } else if (details.primaryVelocity! > 50) {
                controller.activeIndex.value =
                    (controller.activeIndex.value - 1 + total) % total;
              }
            },
            child: Obx(() {
            final cards = List.generate(
              controller.featuredProducts.length,
              (index) => _buildCard(context, controller, index),
            );
            final total = controller.featuredProducts.length;
            final activeIndex = controller.activeIndex.value;
            final zValues = List.generate(
              total,
              (index) {
                int offset =
                    (((index - activeIndex + 2) % total) + total) % total - 2;
                switch (offset) {
                  case 0:
                    return 30;
                  case 1:
                  case -1:
                    return 20;
                  case 2:
                  case -2:
                    return 10;
                  default:
                    return 0;
                }
              },
            );
            final indices = List.generate(total, (i) => i);
            indices.sort((a, b) => zValues[a].compareTo(zValues[b]));
            return Stack(
              alignment: Alignment.center,
              children: indices.map((i) => cards[i]).toList(),
            );
          }),
          ),
        ),
      ],
    );
  }

  Widget _buildCard(BuildContext context, AppController controller, int index) {
    final total = controller.featuredProducts.length;
    final activeIndex = controller.activeIndex.value;

    // offset calculation same as JS: (((i - activeIndex + 2) % total) + total) % total - 2
    int offset = (((index - activeIndex + 2) % total) + total) % total - 2;

    double x = 0;
    double scale = 1;
    double opacity = 1;
    int z = 0;

    switch (offset) {
      case 0:
        x = 0;
        scale = 1;
        opacity = 1;
        z = 30;
        break;
      case 1:
        x = 118;
        scale = 0.58;
        opacity = 1;
        z = 20;
        break;
      case -1:
        x = -118;
        scale = 0.58;
        opacity = 1;
        z = 20;
        break;
      case 2:
        x = 190;
        scale = 0.4;
        opacity = 0.55;
        z = 10;
        break;
      case -2:
        x = -190;
        scale = 0.4;
        opacity = 0.55;
        z = 10;
        break;
    }

    final product = controller.featuredProducts[index];
    Color bgColor = _parseColor(product.bg ?? '#ffffff');

    return AnimatedPositioned(
      key: ValueKey(controller.featuredProducts[index].id),
      duration: const Duration(milliseconds: 550),
      curve: Curves.easeInOutCubic,
      // We position it centered by left/right, and translate via Transform
      left: MediaQuery.of(context).size.width / 2 - 104, // half of 208
      top: 0,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 550),
        opacity: opacity,
        child: GestureDetector(
          onTap: () {
            if (offset != 0) {
              controller.activeIndex.value =
                  (controller.activeIndex.value + offset + total) % total;
            } else {
              // Open product details (will implement later)
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 550),
            curve: Curves.easeInOutCubic,
            transformAlignment: Alignment.center,
            transform: Matrix4.identity()
              ..translate(x, 0.0)
              ..scale(scale),
            width: 208,
            height: 250,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(offset == 0 ? 0.2 : 0.1),
                  blurRadius: offset == 0 ? 20 : 10,
                  offset: Offset(0, offset == 0 ? 10 : 5),
                ),
              ],
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  product.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      Container(color: Colors.grey.shade300),
                ),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 550),
                  color: bgColor.withOpacity(offset == 0 ? 0.0 : 0.15),
                  // Note: mix-blend-mode multiply is hard to replicate exactly without ColorFiltered,
                  // but simple opacity tint works okay for this demo
                ),
                if (offset == 0)
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  product.label ?? '',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.black87,
                                  ),
                                ),
                                Text(
                                  'Up to ${product.discount} OFF',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () => controller.toggleFavorite(product.id),
                            child: Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.8),
                                shape: BoxShape.circle,
                              ),
                              child: Obx(() {
                                bool isFav = controller.favorites.contains(
                                  product.id,
                                );
                                return Icon(
                                  isFav
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFav
                                      ? Colors.red.shade400
                                      : Colors.white,
                                  size: 16,
                                );
                              }),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _parseColor(String hex) {
    hex = hex.replaceAll('#', '');
    if (hex.length == 6) {
      hex = 'FF$hex';
    }
    return Color(int.parse(hex, radix: 16));
  }
}
