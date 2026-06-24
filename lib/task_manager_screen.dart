import 'package:flutter/material.dart';

class TaskManagerScreen extends StatefulWidget {
  const TaskManagerScreen({super.key});

  @override
  State<TaskManagerScreen> createState() => _TaskManagerScreenState();
}

class _TaskManagerScreenState extends State<TaskManagerScreen> {
  final List<String> _tasks = [
    'Assignment of volunteers to shelters in Khan Younis',
    'Distribution of medical supplies in Khan Younis',
    'Coordination of medical supplies in Khan Younis',
    'Registration of new volunteers in Gaza',
    'Delivery of clean water to the Beach Camp',
  ];

  final Set<String> _completedTasks = {};

  void _removeTask(String task, int index) {
    setState(() {
      _tasks.removeAt(index);
      _completedTasks.remove(task);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Deleted: $task'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() => _tasks.insert(index, task));
          },
        ),
        duration: const Duration(seconds: 4),
      ),
    );
  }

  void _toggleComplete(String task) {
    setState(() {
      if (_completedTasks.contains(task)) {
        _completedTasks.remove(task);
      } else {
        _completedTasks.add(task);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // ضبط اتجاه الشاشة بالكامل إلى LTR (من اليسار إلى اليمين) للغة الإنجليزية
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Task Manager'),
          backgroundColor: Colors.green[700],
          foregroundColor: Colors.white,
          centerTitle: false, // يضمن بقاء العنوان على اليسار بجانب سهم الرجوع الافتراضي
        ),
        body: ReorderableListView.builder(
          // تعطيل المقابض الافتراضية لمنع التداخل مع الـ Checkbox
          buildDefaultDragHandles: false, 
          padding: const EdgeInsets.symmetric(vertical: 8),
          itemCount: _tasks.length,
          onReorder: (oldIndex, newIndex) {
            setState(() {
              if (newIndex > oldIndex) newIndex--;
              final task = _tasks.removeAt(oldIndex);
              _tasks.insert(newIndex, task);
            });
          },
          itemBuilder: (context, index) {
            final task = _tasks[index];
            final isCompleted = _completedTasks.contains(task);

            return Dismissible(
              key: ValueKey(task),
              // السحب يبدأ من اليسار إلى اليمين للحذف
              direction: DismissDirection.startToEnd,
              onDismissed: (_) => _removeTask(task, index),
              background: Container(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.only(left: 24),
                color: Colors.red[600],
                child: const Icon(Icons.delete, color: Colors.white, size: 32),
              ),
              child: Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                elevation: 2,
                color: isCompleted ? Colors.green[50] : Colors.white,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      // 1. الـ Checkbox يظهر أولاً على اليسار
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Checkbox(
                          value: isCompleted,
                          activeColor: Colors.green[700],
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          onChanged: (_) => _toggleComplete(task),
                        ),
                      ),
                      
                      // 2. نص المهمة يبدأ محاذاته من اليسار تلقائياً
                      Expanded(
                        child: Text(
                          task,
                          style: TextStyle(
                            fontSize: 16,
                            color: isCompleted ? Colors.grey : Colors.black87,
                            decoration: isCompleted ? TextDecoration.lineThrough : null,
                            decorationThickness: 2,
                            decorationColor: Colors.grey[600],
                          ),
                        ),
                      ),

                      // 3. مقبض السحب المخصص يظهر في أقصى اليمين (نهاية السطر)
                      ReorderableDragStartListener(
                        index: index,
                        child: const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Icon(Icons.drag_handle, color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}