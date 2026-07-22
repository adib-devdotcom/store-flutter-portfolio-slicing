import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: 300,
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(40),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 20,
              offset: Offset(0, 10),
            ),
          ],
          border: Border.all(color: Colors.white.withOpacity(0.5)),
        ),
        child: Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildNavItem(
                icon: Icons.favorite_border,
                label: 'Fav',
                page: 'favorites',
                controller: controller,
              ),
              _buildHomeItem(controller),
              _buildNavItem(
                icon: Icons.person_outline,
                label: 'Profile',
                page: 'profile',
                controller: controller,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required String page,
    required AppController controller,
  }) {
    final isSelected = controller.currentPage.value == page;

    return GestureDetector(
      onTap: () => controller.currentPage.value = page,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isSelected ? Colors.grey[100] : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: isSelected ? Colors.black : Colors.grey[400],
              size: 20,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? Colors.black : Colors.grey[400],
            ),
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 2),
              width: 12,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHomeItem(AppController controller) {
    final isSelected = controller.currentPage.value == 'home';

    return GestureDetector(
      onTap: () => controller.currentPage.value = 'home',
      child: Container(
        margin: const EdgeInsets.only(bottom: 20), // Raised effect
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: isSelected ? Colors.grey[900] : Colors.grey[200],
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 2),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: Colors.grey[900]!.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ]
              : null,
        ),
        child: Icon(
          Icons.home_outlined,
          color: isSelected ? Colors.white : Colors.grey[500],
          size: 20,
        ),
      ),
    );
  }
}
