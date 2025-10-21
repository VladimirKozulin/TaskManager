import 'package:flutter/material.dart';
import '../models/task.dart';
import '../services/task_service.dart';
import '../widgets/task_item.dart';
import '../widgets/add_task_dialog.dart';

/// Экран списка задач
/// Отображает все задачи и позволяет управлять ими
class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  final TaskService _taskService = TaskService();
  List<Task> _tasks = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  /// Загрузка списка задач
  Future<void> _loadTasks() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final tasks = await _taskService.getAllTasks();
      setState(() {
        // Создаем изменяемую копию списка
        _tasks = List<Task>.from(tasks);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Ошибка загрузки задач: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  /// Показать диалог добавления новой задачи
  Future<void> _showAddTaskDialog() async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) => const AddTaskDialog(),
    );

    if (result != null) {
      try {
        final newTask = await _taskService.addTask(
          result['title']!,
          result['description']!,
        );
        
        // Оптимизация: добавляем задачу локально без перезагрузки
        setState(() {
          _tasks.add(newTask);
        });
        
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Задача добавлена'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 1),
          ),
        );
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Ошибка добавления задачи: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// Переключить статус выполнения задачи
  Future<void> _toggleTaskCompletion(Task task) async {
    // Оптимистичное обновление UI (сначала меняем UI, потом отправляем на сервер)
    final taskIndex = _tasks.indexWhere((t) => t.id == task.id);
    if (taskIndex == -1) return;
    
    setState(() {
      _tasks[taskIndex] = task.copyWith(isCompleted: !task.isCompleted);
    });
    
    try {
      // Обновляем на "сервере" в фоне
      await _taskService.toggleTaskCompletion(task.id);
    } catch (e) {
      // В случае ошибки откатываем изменения
      setState(() {
        _tasks[taskIndex] = task;
      });
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Ошибка обновления задачи: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  /// Удалить задачу
  Future<void> _deleteTask(Task task) async {
    // Диалог подтверждения теперь в TaskItem (Dismissible)
    // Здесь только логика удаления
    
    // Сохраняем задачу для возможного отката
    final taskIndex = _tasks.indexWhere((t) => t.id == task.id);
    final removedTask = task;
    
    // Оптимистичное удаление из UI
    setState(() {
      _tasks.removeWhere((t) => t.id == task.id);
    });
    
    try {
      // Удаляем на "сервере" в фоне
      await _taskService.deleteTask(task.id);
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Задача удалена'),
          backgroundColor: Colors.orange,
          duration: Duration(seconds: 1),
        ),
      );
    } catch (e) {
      // В случае ошибки возвращаем задачу обратно
      setState(() {
        _tasks.insert(taskIndex, removedTask);
      });
      
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Ошибка удаления задачи: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  /// Выход из системы
  Future<void> _handleLogout() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Выйти из системы?'),
        content: const Text('Вы уверены, что хотите выйти?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Отмена'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Выйти'),
          ),
        ],
      ),
    );

    if (confirm == true && mounted) {
      Navigator.of(context).pushReplacementNamed('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    // Подсчет активных и выполненных задач
    final activeTasks = _tasks.where((task) => !task.isCompleted).length;
    final completedTasks = _tasks.where((task) => task.isCompleted).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Мои задачи'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _handleLogout,
            tooltip: 'Выйти',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Статистика задач
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: Colors.blue.shade50,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem(
                        'Всего',
                        _tasks.length.toString(),
                        Colors.blue,
                      ),
                      _buildStatItem(
                        'Активных',
                        activeTasks.toString(),
                        Colors.orange,
                      ),
                      _buildStatItem(
                        'Выполнено',
                        completedTasks.toString(),
                        Colors.green,
                      ),
                    ],
                  ),
                ),
                
                // Список задач
                Expanded(
                  child: _tasks.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.task_alt,
                                size: 80,
                                color: Colors.grey.shade300,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                'Нет задач',
                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Добавьте новую задачу',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey.shade400,
                                ),
                              ),
                            ],
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: _loadTasks,
                          child: ListView.builder(
                            padding: const EdgeInsets.all(8),
                            itemCount: _tasks.length,
                            itemBuilder: (context, index) {
                              final task = _tasks[index];
                              return TaskItem(
                                task: task,
                                onToggle: () => _toggleTaskCompletion(task),
                                onDelete: () => _deleteTask(task),
                              );
                            },
                          ),
                        ),
                ),
              ],
            ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF6C5CE7), Color(0xFFA29BFE)],
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6C5CE7).withOpacity(0.4),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: _showAddTaskDialog,
          backgroundColor: Colors.transparent,
          elevation: 0,
          icon: const Icon(Icons.add_rounded, size: 24),
          label: const Text(
            'Новая задача',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }

  /// Виджет статистики
  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
