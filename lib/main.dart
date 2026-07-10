import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/app_controller.dart';
import 'screens/home_page.dart';
import 'screens/favorites_page.dart';
import 'screens/profile_page.dart';
import 'widgets/bottom_nav_bar.dart';
import 'widgets/shimmer_loading.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Furniture Shop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        scaffoldBackgroundColor: Colors.grey[100],
        useMaterial3: true,
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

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
                children: const [HomePage(), FavoritesPage(), ProfilePage()],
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
