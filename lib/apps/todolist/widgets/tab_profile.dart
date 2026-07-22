import 'package:flutter/material.dart';
import 'dart:math';

class TabProfile extends StatefulWidget {
  const TabProfile({super.key});

  @override
  State<TabProfile> createState() => _TabProfileState();
}

class _TabProfileState extends State<TabProfile> with SingleTickerProviderStateMixin {
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;

  late AnimationController _listController;
  late Animation<double> _dividerProgress;
  late Animation<double> _listProgress;

  @override
  void initState() {
    super.initState();

    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _flipAnimation = Tween<double>(begin: 0, end: 4 * pi).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.elasticOut),
    );

    _listController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _dividerProgress = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _listController, curve: Curves.easeOutCubic),
    );

    _listProgress = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _listController, curve: Curves.easeOutCubic),
    );

    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) {
        _flipController.forward();
        _listController.forward();
      }
    });
  }

  @override
  void dispose() {
    _flipController.dispose();
    _listController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        const Padding(
          padding: EdgeInsets.only(left: 24, right: 24, top: 24),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text('Profile', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28)),
          ),
        ),
        AnimatedBuilder(
          animation: _flipAnimation,
          builder: (context, child) {
            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(_flipAnimation.value),
              child: child,
            );
          },
          child: Center(
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.amber.shade300, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.amber.shade100.withAlpha(120),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const CircleAvatar(
                backgroundColor: Color(0xFFE0E0E0),
                backgroundImage: NetworkImage('https://api.dicebear.com/7.x/notionists/png?seed=Aneira&size=128'),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text('Alexandra Doe', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        const Text('alexandra@example.com', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 32),
        // Animated divider that grows from left to right
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: AnimatedBuilder(
            animation: _dividerProgress,
            builder: (context, child) {
              return ClipRRect(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: _dividerProgress.value,
                    child: const Divider(height: 1, thickness: 1),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        _buildAnimatedListTile(0, Icons.settings, 'Settings', () {}),
        _buildAnimatedListTile(1, Icons.help_outline, 'Help & Support', () {}),
        _buildAnimatedListTile(2, Icons.logout, 'Logout', () {}, isRed: true),
      ],
    );
  }

  Widget _buildAnimatedListTile(int index, IconData icon, String title, VoidCallback onTap, {bool isRed = false}) {
    return _ProfileListItem(
      index: index,
      icon: icon,
      title: title,
      isRed: isRed,
      onTap: onTap,
    );
  }
}

class _ProfileListItem extends StatefulWidget {
  final int index;
  final IconData icon;
  final String title;
  final bool isRed;
  final VoidCallback onTap;

  const _ProfileListItem({
    required this.index,
    required this.icon,
    required this.title,
    required this.isRed,
    required this.onTap,
  });

  @override
  State<_ProfileListItem> createState() => _ProfileListItemState();
}

class _ProfileListItemState extends State<_ProfileListItem> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );

    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _slide = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    Future.delayed(Duration(milliseconds: widget.index * 150 + 500), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: ListTile(
          leading: Icon(widget.icon, color: widget.isRed ? Colors.red : null),
          title: Text(widget.title, style: TextStyle(color: widget.isRed ? Colors.red : null)),
          trailing: const Icon(Icons.chevron_right),
          onTap: widget.onTap,
        ),
      ),
    );
  }
}
