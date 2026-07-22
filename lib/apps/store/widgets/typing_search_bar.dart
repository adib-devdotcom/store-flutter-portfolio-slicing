import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';

class TypingSearchBar extends StatefulWidget {
  const TypingSearchBar({super.key});

  @override
  State<TypingSearchBar> createState() => _TypingSearchBarState();
}

class _TypingSearchBarState extends State<TypingSearchBar>
    with SingleTickerProviderStateMixin {
  final controller = Get.find<AppController>();
  late AnimationController _cursorController;
  late Animation<double> _cursorOpacity;

  final List<String> _hints = [
    'Cari apa?',
    'Search furniture...',
    'Find your style...',
    'Discover comfort...',
  ];

  int _hintIndex = 0;
  int _charIndex = 0;
  bool _isTyping = true; // true = typing forward, false = erasing
  String _currentText = '';
  Timer? _typeTimer;

  @override
  void initState() {
    super.initState();
    _cursorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);
    _cursorOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _cursorController, curve: Curves.easeInOut),
    );

    _startTyping();
  }

  @override
  void dispose() {
    _typeTimer?.cancel();
    _cursorController.dispose();
    super.dispose();
  }

  void _startTyping() {
    final hint = _hints[_hintIndex];
    _typeTimer?.cancel();

    if (_isTyping) {
      if (_charIndex <= hint.length) {
        _typeTimer = Timer(const Duration(milliseconds: 80), () {
          if (mounted && controller.searchQuery.value.isEmpty) {
            setState(() {
              _currentText = hint.substring(0, _charIndex);
              _charIndex++;
            });
            _startTyping();
          }
        });
      } else {
        // Pause at full text, then start erasing
        _typeTimer = Timer(const Duration(seconds: 2), () {
          if (mounted && controller.searchQuery.value.isEmpty) {
            setState(() {
              _isTyping = false;
            });
            _startTyping();
          }
        });
      }
    } else {
      if (_charIndex > 0) {
        _typeTimer = Timer(const Duration(milliseconds: 40), () {
          if (mounted && controller.searchQuery.value.isEmpty) {
            setState(() {
              _charIndex--;
              _currentText = hint.substring(0, _charIndex);
            });
            _startTyping();
          }
        });
      } else {
        // Move to next hint
        _typeTimer = Timer(const Duration(milliseconds: 300), () {
          if (mounted && controller.searchQuery.value.isEmpty) {
            setState(() {
              _hintIndex = (_hintIndex + 1) % _hints.length;
              _isTyping = true;
            });
            _startTyping();
          }
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          alignment: Alignment.centerLeft,
          children: [
            TextField(
              onChanged: (val) => controller.searchQuery.value = val,
              decoration: InputDecoration(
                hintText: '',
                hintStyle: TextStyle(fontSize: 14, color: Colors.grey.shade500),
                prefixIcon: Icon(
                  Icons.search,
                  size: 20,
                  color: Colors.grey.shade400,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                suffixIcon: Obx(
                  () => controller.searchQuery.value.isNotEmpty
                      ? IconButton(
                          icon: Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.grey.shade400,
                          ),
                          onPressed: () {
                            controller.searchQuery.value = '';
                          },
                        )
                      : const SizedBox.shrink(),
                ),
              ),
            ),
            // Typing hint overlay
            Obx(() {
              if (controller.searchQuery.value.isNotEmpty) {
                return const SizedBox.shrink();
              }
              return Positioned(
                left: 56,
                child: Row(
                  children: [
                    Text(
                      _currentText,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade500,
                      ),
                    ),
                    FadeTransition(
                      opacity: _cursorOpacity,
                      child: Container(
                        width: 1.5,
                        height: 18,
                        color: Colors.grey.shade400,
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
