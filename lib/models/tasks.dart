
class Task {
  String title;
  bool completed;
  DateTime date;

  Task({
    required this.title,
    required this.date,
    this.completed = false,
  });
}
