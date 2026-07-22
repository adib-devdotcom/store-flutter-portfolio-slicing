import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/portal_controller.dart';
import '../widgets/app_card.dart';
import '../../core/apps_model.dart';
import '../../main.dart';
import '../../apps/todolist/pages/todolist_main_page.dart';

class PortalPage extends StatelessWidget {
  const PortalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PortalController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Apps'),
        backgroundColor: Colors.amber,
        centerTitle: true,
      ),
      body: Obx(() {
        if (controller.apps.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.separated(
          key: const ValueKey('app-list'),
          padding: const EdgeInsets.all(16),
          itemCount: controller.apps.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final app = controller.apps[index];
            return AppCard(
              app: app,
              onTap: app.status == 'active'
                  ? () {
                      Widget page;
                      if (app.id == 'store') {
                        page = const StoreScreen();
                      } else {
                        page = const TodolistMainPage();
                      }

                      // Simple splash that shows icon centered then fades to app
                      Navigator.of(context).push(
                        PageRouteBuilder(
                          transitionDuration: const Duration(milliseconds: 600),
                          pageBuilder: (context, animation, secondary) =>
                              _SimpleSplash(page: page, assetPath: app.icon),
                        ),
                      );
                    }
                  : null,
            );
          },
        );
      }),
    );
  }
}

class _SimpleSplash extends StatefulWidget {
  final Widget page;
  final String assetPath;

  const _SimpleSplash({required this.page, required this.assetPath});

  @override
  State<_SimpleSplash> createState() => _SimpleSplashState();
}

class _SimpleSplashState extends State<_SimpleSplash>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeOut;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeOut = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 1.0, curve: Curves.easeOut),
      ),
    );

    // Wait a moment, then fade out and navigate
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) {
        _controller.forward();
      }
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => widget.page),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          color: Colors.white.withOpacity(_fadeOut.value),
          child: Center(
            child: Opacity(
              opacity: _fadeOut.value,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  widget.assetPath,
                  width: 120,
                  height: 120,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
