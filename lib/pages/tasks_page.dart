
import 'package:material_ui/material_ui.dart';
import '../models/tasks.dart';

class TasksPage extends StatefulWidget {
  final List<Task> tasks;
  final DateTime selectedDate;
  final Function(String, DateTime) onAddTask;
  final Function(Task, bool) onToggleTask;
  final Function(Task) onRemoveTask;

  const TasksPage({
    super.key,
    required this.tasks,
    required this.selectedDate,
    required this.onAddTask,
    required this.onToggleTask,
    required this.onRemoveTask,
  });

  @override
  State<TasksPage> createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  final TextEditingController taskController =
      TextEditingController();

  void addTask() {
    final title = taskController.text.trim();

    if (title.isEmpty) return;

    widget.onAddTask(title, widget.selectedDate);
    taskController.clear();
  }

  @override
  void dispose() {
    taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tasksForSelectedDate = widget.tasks.where((task) {
      return DateUtils.dateOnly(task.date) ==
          DateUtils.dateOnly(widget.selectedDate);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF211A38),
        foregroundColor: Colors.white,
        title: const Text(
          'FocusDay',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 15),
            const Text(
              'Olá! Vamos começar?',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            const Text(
              'Seu dia, sob controle.',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF211A38),
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Minhas tarefas',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: taskController,
                    decoration: const InputDecoration(
                      hintText: 'Digite uma tarefa...',
                      border: OutlineInputBorder(),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                    onSubmitted: (_) => addTask(),
                  ),
                ),
                const SizedBox(width: 10),
                IconButton.filled(
                  onPressed: addTask,
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFF8B5CF6),
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Expanded(
              child: tasksForSelectedDate.isEmpty
                  ? const Center(
                      child: Text('Nenhuma tarefa cadastrada.'),
                    )
                  : ListView.builder(
                      itemCount: tasksForSelectedDate.length,
                      itemBuilder: (context, index) {
                        final task = tasksForSelectedDate[index];

                        return Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            leading: Checkbox(
                              value: task.completed,
                              activeColor: const Color(0xFF8B5CF6),
                              onChanged: (value) {
                                widget.onToggleTask(
                                  task,
                                  value ?? false,
                                );
                              },
                            ),
                            title: Text(
                              task.title,
                              style: TextStyle(
                                decoration: task.completed
                                    ? TextDecoration.lineThrough
                                    : TextDecoration.none,
                                color: task.completed
                                    ? Colors.grey
                                    : Colors.black,
                              ),
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete_outline,
                                color: Colors.red,
                              ),
                              onPressed: () {
                                widget.onRemoveTask(task);
                              },
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
