import '../models/task.dart';

/// Сервис управления задачами
/// Предоставляет CRUD операции для работы с задачами
class TaskService {
  // Список задач в памяти (мок-данные)
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Изучить Flutter',
      description: 'Освоить основы разработки на Flutter',
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Task(
      id: '2',
      title: 'Создать ToDo приложение',
      description: 'Разработать простое приложение для управления задачами',
      isCompleted: false,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Task(
      id: '3',
      title: 'Написать документацию',
      description: 'Подготовить README с инструкциями',
      isCompleted: true,
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
  ];

  /// Получить все задачи
  Future<List<Task>> getAllTasks() async {
    // Имитация задержки сетевого запроса (уменьшена для производительности)
    await Future.delayed(const Duration(milliseconds: 100));
    return List.unmodifiable(_tasks);
  }

  /// Получить задачу по ID
  Future<Task?> getTaskById(String id) async {
    // Без задержки - мгновенный поиск в памяти
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Добавить новую задачу
  Future<Task> addTask(String title, String description) async {
    // Минимальная задержка
    await Future.delayed(const Duration(milliseconds: 50));
    
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      description: description,
      isCompleted: false,
      createdAt: DateTime.now(),
    );
    
    _tasks.add(newTask);
    return newTask;
  }

  /// Обновить задачу
  Future<Task> updateTask(Task updatedTask) async {
    // Без задержки - мгновенное обновление в памяти
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
      return updatedTask;
    }
    
    throw Exception('Задача не найдена');
  }

  /// Переключить статус выполнения задачи
  Future<Task> toggleTaskCompletion(String id) async {
    final task = await getTaskById(id);
    if (task != null) {
      final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
      return updateTask(updatedTask);
    }
    
    throw Exception('Задача не найдена');
  }

  /// Удалить задачу
  Future<void> deleteTask(String id) async {
    // Без задержки - мгновенное удаление из памяти
    _tasks.removeWhere((task) => task.id == id);
  }

  /// Получить количество невыполненных задач
  Future<int> getIncompleteTasksCount() async {
    final tasks = await getAllTasks();
    return tasks.where((task) => !task.isCompleted).length;
  }
}
