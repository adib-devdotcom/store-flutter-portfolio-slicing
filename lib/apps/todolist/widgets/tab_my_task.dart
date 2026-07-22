import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/task_item_card.dart';
import '../widgets/animated_list_item.dart';

class TabMyTask extends StatelessWidget {
  const TabMyTask({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(24.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('My Tasks', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28)),
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: TabBar(
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                color: const Color(0xFF90B582),
                borderRadius: BorderRadius.circular(12),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey,
              dividerColor: Colors.transparent,
              tabs: const [
                Tab(text: 'Pending'),
                Tab(text: 'Completed'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: TabBarView(
              children: [
                _buildList(dummyTasks.where((t) => !t.isDone).toList()),
                _buildList(dummyTasks.where((t) => t.isDone).toList()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(List<TodoTask> tasks) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        return AnimatedListItem(
          index: index,
          child: TaskItemCard(task: tasks[index]),
        );
      },
    );
  }
}
