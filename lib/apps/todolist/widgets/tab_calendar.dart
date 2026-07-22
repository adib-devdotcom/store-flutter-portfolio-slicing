import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/task_item_card.dart';
import '../widgets/animated_list_item.dart';

class TabCalendar extends StatefulWidget {
  const TabCalendar({super.key});

  @override
  State<TabCalendar> createState() => _TabCalendarState();
}

class _TabCalendarState extends State<TabCalendar> {
  // Use date string format 'YYYY-MM-DD' for selected date tracking
  String _selectedDate = '2026-01-07';
  String? _selectedPriority; // null means 'All'
  
  // Track selected month/year for dropdown
  String _selectedMonthYear = 'Jan 2026';

  // Helper lists for the UI strip
  final List<Map<String, String>> _dates = [
    {'day': 'Sun', 'date': '6', 'fullDate': '2026-01-06'},
    {'day': 'Mon', 'date': '7', 'fullDate': '2026-01-07'},
    {'day': 'Tue', 'date': '8', 'fullDate': '2026-01-08'},
    {'day': 'Wed', 'date': '9', 'fullDate': '2026-01-09'},
    {'day': 'Thu', 'date': '10', 'fullDate': '2026-01-10'},
    {'day': 'Fri', 'date': '11', 'fullDate': '2026-01-11'},
    {'day': 'Sat', 'date': '12', 'fullDate': '2026-01-12'},
  ];

  void _showMonthPicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        return Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Select Month', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Jan 2026', textAlign: TextAlign.center),
                selected: _selectedMonthYear == 'Jan 2026',
                onTap: () {
                  setState(() => _selectedMonthYear = 'Jan 2026');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Feb 2026', textAlign: TextAlign.center),
                selected: _selectedMonthYear == 'Feb 2026',
                onTap: () {
                  setState(() => _selectedMonthYear = 'Feb 2026');
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text('Mar 2026', textAlign: TextAlign.center),
                selected: _selectedMonthYear == 'Mar 2026',
                onTap: () {
                  setState(() => _selectedMonthYear = 'Mar 2026');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(),
        _buildDateStrip(),
        _buildPriorityFilter(),
        Expanded(child: _buildTaskList()),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Good Morning,', style: TextStyle(color: Colors.grey, fontSize: 14)),
              Text('Alexandra', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
            ],
          ),
          GestureDetector(
            onTap: _showMonthPicker,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Text(_selectedMonthYear, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateStrip() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: _dates.map((dateObj) {
          final isSelected = dateObj['fullDate'] == _selectedDate;
          final taskCount = dummyTasks.where((t) => t.date == dateObj['fullDate']).length;
          return _buildDateItem(
            dateObj['day']!, 
            dateObj['date']!, 
            isSelected,
            taskCount,
            () {
              setState(() {
                _selectedDate = dateObj['fullDate']!;
              });
            }
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDateItem(String day, String date, bool isSelected, int taskCount, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Text(day, style: TextStyle(color: isSelected ? Colors.black : Colors.grey, fontSize: 12)),
          const SizedBox(height: 8),
          Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: isSelected
                    ? BoxDecoration(
                        border: Border.all(color: const Color(0xFFE8B273), width: 1.5),
                        shape: BoxShape.circle,
                      )
                    : const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.transparent,
                      ),
                child: Text(
                  date,
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                    fontSize: 16,
                  ),
                ),
              ),
              if (taskCount > 0)
                Positioned(
                  top: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF90B582),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      taskCount.toString(),
                      style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold),
                    ),
                  ),
                )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPriorityFilter() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Row(
        children: [
          const Text('Priority Level', style: TextStyle(fontWeight: FontWeight.bold)),
          const Spacer(),
          _buildFilterChip('Low', const Color(0xFF90B582)),
          const SizedBox(width: 8),
          _buildFilterChip('Medium', const Color(0xFFE8B273)),
          const SizedBox(width: 8),
          _buildFilterChip('High', const Color(0xFFE57373)),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, Color color) {
    final isSelected = _selectedPriority == label;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPriority = _selectedPriority == label ? null : label;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? color : Colors.transparent,
          border: Border.all(color: isSelected ? color : color.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label, 
          style: TextStyle(
            fontSize: 12, 
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildTaskList() {
    var activeTasks = dummyTasks.where((t) => t.date == _selectedDate).toList();
    
    if (_selectedPriority != null) {
      Color targetColor;
      if (_selectedPriority == 'Low') targetColor = const Color(0xFF90B582);
      else if (_selectedPriority == 'Medium') targetColor = const Color(0xFFE8B273);
      else targetColor = const Color(0xFFE57373); // High

      activeTasks = activeTasks.where((t) => t.priorityColor == targetColor).toList();
    }
    
    if (activeTasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_available, size: 48, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text('No tasks match', style: TextStyle(color: Colors.grey[500])),
          ],
        ),
      );
    }
    
    // Key based on selected date & priority to force animation replay
    return ListView.builder(
      key: ValueKey('$_selectedDate-$_selectedPriority'),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      itemCount: activeTasks.length,
      itemBuilder: (context, index) {
        return AnimatedListItem(
          index: index,
          child: TaskItemCard(task: activeTasks[index]),
        );
      },
    );
  }
}
