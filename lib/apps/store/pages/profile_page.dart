import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AppController>();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            bottom: 100,
            top: 24,
            left: 24,
            right: 24,
          ),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildStats(controller),
              const SizedBox(height: 24),
              _buildSettings(controller),
              const SizedBox(height: 24),
              _buildSupport(),
              const SizedBox(height: 16),
              _buildCartReminder(controller),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(colors: [Colors.blue, Colors.blueAccent]),
            boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
          ),
          clipBehavior: Clip.antiAlias,
          child: Image.network(
            'https://i.pravatar.cc/200?u=lucas',
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                const Icon(Icons.person, color: Colors.white, size: 40),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Lucas Bailey',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(
          'lucas.bailey@email.com',
          style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
        ),
      ],
    );
  }

  Widget _buildStats(AppController controller) {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Favorites',
            Obx(
              () => Text(
                controller.favorites.length.toString(),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'In Cart',
            Obx(
              () => Text(
                controller.cartCount.value.toString(),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            'Orders',
            const Text(
              '12',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(String label, Widget valueWidget) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        children: [
          valueWidget,
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }

  Widget _buildSettings(AppController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'SETTINGS',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade400,
              letterSpacing: 1,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Column(
            children: [
              _buildSwitchTile(
                icon: '🔔',
                title: 'Notifications',
                valueObs: controller.settingsNotifications,
                onChanged: (val) =>
                    controller.settingsNotifications.value = val,
              ),
              const Divider(height: 1, indent: 48),
              _buildSwitchTile(
                icon: '🌙',
                title: 'Dark Mode',
                valueObs: controller.settingsDarkMode,
                onChanged: (val) => controller.settingsDarkMode.value = val,
              ),
              const Divider(height: 1, indent: 48),
              _buildListTile(
                icon: '🔒',
                title: 'Privacy',
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSupport() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(
            'SUPPORT',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey.shade400,
              letterSpacing: 1,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: Column(
            children: [
              _buildListTile(
                icon: '❓',
                title: 'Help Center',
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
              ),
              const Divider(height: 1, indent: 48),
              _buildListTile(
                icon: 'ℹ️',
                title: 'About',
                trailing: Text(
                  'v1.0.0',
                  style: TextStyle(color: Colors.grey.shade400, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildListTile({
    required String icon,
    required String title,
    required Widget trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Text(icon, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
          trailing,
        ],
      ),
    );
  }

  Widget _buildSwitchTile({
    required String icon,
    required String title,
    required RxBool valueObs,
    required Function(bool) onChanged,
  }) {
    return Obx(() {
      bool val = valueObs.value;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            Text(icon, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Switch(
              value: val,
              onChanged: onChanged,
              activeColor: Colors.black,
              activeTrackColor: Colors.black,
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: Colors.grey.shade300,
            ),
          ],
        ),
      );
    });
  }

  Widget _buildCartReminder(AppController controller) {
    return Obx(() {
      if (controller.cartCount.value == 0) return const SizedBox.shrink();
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFFF8E1), Color(0xFFFFF3E0)],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.amber.shade100),
        ),
        child: Row(
          children: [
            const Text('🛒', style: TextStyle(fontSize: 18)),
            const SizedBox(width: 8),
            Text(
              'You have \${controller.cartCount.value} item(s) in cart',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      );
    });
  }
}
