import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../pages/todolist_task_detail_page.dart';

class TaskItemCard extends StatefulWidget {
  final TodoTask task;

  const TaskItemCard({super.key, required this.task});

  @override
  State<TaskItemCard> createState() => _TaskItemCardState();
}

class _TaskItemCardState extends State<TaskItemCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    // Start animation slightly after the list item appears
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        _controller.forward();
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
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const TodolistTaskDetailPage()));
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: widget.task.priorityColor.withOpacity(0.4), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: widget.task.priorityColor.withOpacity(0.05),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            SizedBox(
              width: (widget.task.avatars.length * 18.0) + 12.0,
              height: 28,
              child: Stack(
                clipBehavior: Clip.none,
                children: List.generate(widget.task.avatars.length, (index) {
                  int renderIndex = widget.task.avatars.length - 1 - index;
                  String avId = widget.task.avatars[renderIndex];
                  
                  return AnimatedBuilder(
                    animation: _slideAnimation,
                    builder: (context, child) {
                      // Calculate offset: starts at 0 (all stacked), ends at target position
                      // Apply staggered delay per avatar for smooth peel-out effect
                      double delayStart = renderIndex * 0.15;
                      double progress = (_slideAnimation.value - delayStart) / (1.0 - delayStart);
                      progress = progress.clamp(0.0, 1.0);
                      
                      // Use a spring-like curve for individual avatar pop
                      double smoothProgress = Curves.easeOutBack.transform(progress);
                      
                      return Positioned(
                        left: (renderIndex * 18.0) * smoothProgress,
                        child: child!,
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 12,
                        backgroundColor: avId.startsWith('+') 
                            ? widget.task.priorityColor.withOpacity(0.2) 
                            : Colors.grey[200],
                        backgroundImage: avId.startsWith('+') ? null : NetworkImage(avatarUrl(avId)),
                        onBackgroundImageError: (_, __) {},
                        child: avId.startsWith('+')
                            ? Text(avId, style: TextStyle(fontSize: 10, color: widget.task.priorityColor, fontWeight: FontWeight.bold))
                            : null,
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.task.title, 
                    style: TextStyle(
                      fontWeight: FontWeight.bold, 
                      fontSize: 15,
                      decoration: widget.task.isDone ? TextDecoration.lineThrough : null,
                      color: widget.task.isDone ? Colors.grey : Colors.black87,
                    )
                  ),
                  const SizedBox(height: 4),
                  Text(widget.task.time, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ),
            if (widget.task.isDone)
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF2F5F4),
                ),
                child: const Icon(Icons.check, color: Color(0xFF90B582), size: 16),
              )
          ],
        ),
      ),
    );
  }
}
