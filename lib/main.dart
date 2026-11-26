
import 'package:material_ui/material_ui.dart';

import 'models/tasks.dart';
import 'pages/tasks_page.dart';
import 'pages/calendar_page.dart';
import 'pages/profile_page.dart';
import 'pages/login_page.dart';

void main() {
  runApp(const FocusDay());
}

class FocusDay extends StatelessWidget {
  const FocusDay({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FocusDay',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B5CF6),
        ),
        useMaterial3: true,
      ),
      home: Builder(
        builder: (context) {
          return LoginPage(
            onLoginSuccess: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => MainNavigation(
                    onLogout: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  final VoidCallback onLogout;

  const MainNavigation({
    super.key,
    required this.onLogout,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int selectedIndex = 1;

  DateTime selectedDate = DateUtils.dateOnly(DateTime.now());

  final List<Task> tasks = [
    Task(title: 'Estudar Flutter', date: DateTime.now()),
    Task(
      title: 'Fazer atividade da faculdade',
      date: DateTime.now(),
    ),
    Task(title: 'Organizar minha rotina', date: DateTime.now()),
  ];

  void addTask(String title, DateTime date) {
    setState(() {
      tasks.add(
        Task(
          title: title,
          date: date,
        ),
      );
      sortTasks();
    });
  }

  void toggleTask(Task task, bool completed) {
    setState(() {
      task.completed = completed;
      sortTasks();
    });
  }

  void removeTask(Task task) {
    setState(() {
      tasks.remove(task);
    });
  }

  void sortTasks() {
    tasks.sort((a, b) {
      if (a.completed != b.completed) {
        return a.completed ? 1 : -1;
      }

      return a.title.toLowerCase().compareTo(
            b.title.toLowerCase(),
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      CalendarPage(
        selectedDate: selectedDate,
        onDateChanged: (date) {
          setState(() {
            selectedDate = date;
          });
        },
      ),
      TasksPage(
        tasks: tasks,
        selectedDate: selectedDate,
        onAddTask: addTask,
        onToggleTask: toggleTask,
        onRemoveTask: removeTask,
      ),
      ProfilePage(
        onLogout: widget.onLogout,
      ),
    ];

    return PopScope(
      canPop: false,
      child: Scaffold(
        body: IndexedStack(
          index: selectedIndex,
          children: pages,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: (index) {
            setState(() {
              selectedIndex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.calendar_month_outlined),
              selectedIcon: Icon(Icons.calendar_month),
              label: 'Calendário',
            ),
            NavigationDestination(
              icon: Icon(Icons.check_circle_outline),
              selectedIcon: Icon(Icons.check_circle),
              label: 'Tarefas',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Perfil',
            ),
          ],
        ),
      ),
    );
  }
}
