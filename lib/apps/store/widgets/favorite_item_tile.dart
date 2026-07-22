import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product.dart';
import '../controllers/app_controller.dart';
import '../pages/product_detail_sheet.dart';

class FavoriteItemTile extends StatefulWidget {
  final Product product;
  final int index;

  const FavoriteItemTile({
    super.key,
    required this.product,
    required this.index,
  });

  @override
  State<FavoriteItemTile> createState() => _FavoriteItemTileState();
}

class _FavoriteItemTileState extends State<FavoriteItemTile>
    with TickerProviderStateMixin {
  bool _removing = false;
  late AnimationController _removeController;
  late Animation<double> _scaleAnim;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;

  late AnimationController _clearController;
  late Animation<double> _clearScale;
  late Animation<double> _clearFade;
  late Animation<Offset> _clearSlide;

  AppController get controller => Get.find<AppController>();

  @override
  void initState() {
    super.initState();

    // Single item remove animation
    _removeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _scaleAnim = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _removeController, curve: Curves.easeInBack),
    );
    _fadeAnim = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _removeController, curve: Curves.easeIn),
    );
    _slideAnim = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(2, 0),
    ).animate(
      CurvedAnimation(parent: _removeController, curve: Curves.easeIn),
    );

    // Clear all animation (shrink + fade ke kanan atas)
    _clearController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _clearScale = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _clearController, curve: Curves.easeInBack),
    );
    _clearFade = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _clearController, curve: Curves.easeIn),
    );
    _clearSlide = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(1.5, -3),
    ).animate(
      CurvedAnimation(parent: _clearController, curve: Curves.easeInCubic),
    );

    // Listen for clearing trigger
    ever(controller.animClearing, (bool clearing) {
      if (clearing && !_removing) {
        final delay = widget.index * 80;
        Future.delayed(Duration(milliseconds: delay), () {
          if (mounted && controller.animClearing.value) {
            _clearController.forward().then((_) {
              if (mounted) {
                controller.removeAnimCount.value++;
              }
            });
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _removeController.dispose();
    _clearController.dispose();
    super.dispose();
  }

  void _removeItem() {
    setState(() => _removing = true);
    _removeController.forward().then((_) {
      controller.toggleFavorite(widget.product.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_removeController, _clearController]),
      builder: (context, child) {
        final scale = _removing ? _scaleAnim.value : _clearScale.value;
        final fade = _removing ? _fadeAnim.value : _clearFade.value;
        final slide =
            _removing ? _slideAnim.value : _clearSlide.value;

        return Opacity(
          opacity: fade,
          child: Transform.translate(
            offset: slide * 100,
            child: Transform.scale(
              scale: scale,
              alignment: Alignment.centerRight,
              child: child,
            ),
          ),
        );
      },
      child: GestureDetector(
        onTap: _removing
            ? null
            : () {
                Get.bottomSheet(
                  ProductDetailSheet(product: widget.product),
                  isScrollControlled: true,
                  backgroundColor: Colors.transparent,
                );
              },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade100),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 5,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  widget.product.image,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey.shade200,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.product.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text(
                          widget.product.price,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.product.description,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              widget.product.rating.toString(),
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade600,
                              ),
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: _removing ? null : _removeItem,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.red,
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
