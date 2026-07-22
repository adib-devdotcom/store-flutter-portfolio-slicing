import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:device_preview/device_preview.dart';
import 'portal/pages/portal_page.dart';
import 'apps/store/pages/home_page.dart';
import 'apps/store/pages/favorites_page.dart';
import 'apps/store/pages/profile_page.dart';
import 'apps/store/controllers/app_controller.dart';
import 'apps/store/widgets/bottom_nav_bar.dart';
import 'apps/store/widgets/shimmer_loading.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      defaultDevice: Devices.ios.iPhone13ProMax, // Closest to Pro Max available by default
      isToolbarVisible: false, // Hide the sidebar/settings
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'My Apps',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        scaffoldBackgroundColor: Colors.grey[100],
        useMaterial3: true,
      ),
      home: const PortalPage(),
    );
  }
}

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppController controller = Get.put(AppController());

    return Scaffold(
      body: Obx(() {
        if (controller.loading.value) {
          return const ShimmerLoading();
        }

        return Stack(
          children: [
            Positioned.fill(
              child: IndexedStack(
                index: _getPageIndex(controller.currentPage.value),
                children: [const HomePage(), const FavoritesPage(), const ProfilePage()],
              ),
            ),
            const Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: BottomNavBar(),
            ),
          ],
        );
      }),
    );
  }

  int _getPageIndex(String page) {
    switch (page) {
      case 'home':
        return 0;
      case 'favorites':
        return 1;
      case 'profile':
        return 2;
      default:
        return 0;
    }
  }
}
