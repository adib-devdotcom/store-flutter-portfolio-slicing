import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/task_item_card.dart';
import '../widgets/animated_list_item.dart';

class TabHome extends StatelessWidget {
  const TabHome({super.key});

  @override
  Widget build(BuildContext context) {
    // Show only uncompleted tasks for Home
    final pendingTasks = dummyTasks.where((t) => !t.isDone).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Welcome back,', style: TextStyle(color: Colors.grey, fontSize: 14)),
              Text('Alexandra', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28)),
              SizedBox(height: 8),
              Text('You have 4 tasks to complete today.', style: TextStyle(color: Colors.black54)),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: pendingTasks.length,
            itemBuilder: (context, index) {
              return AnimatedListItem(
                index: index,
                child: TaskItemCard(task: pendingTasks[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}
