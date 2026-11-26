
import 'package:material_ui/material_ui.dart';

class CalendarPage extends StatelessWidget {
  final DateTime selectedDate;
  final Function(DateTime) onDateChanged;

  const CalendarPage({
    super.key,
    required this.selectedDate,
    required this.onDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FC),
      appBar: AppBar(
        title: const Text('Meu calendário'),
        backgroundColor: const Color(0xFF211A38),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Organize seus dias',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF211A38),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Selecione uma data para consultar suas atividades.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Card(
              child: CalendarDatePicker(
                initialDate: selectedDate,
                firstDate: DateTime(2020),
                lastDate: DateTime(2035),
                onDateChanged: (date) {
                  onDateChanged(DateUtils.dateOnly(date));
                },
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Data selecionada:',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${selectedDate.day.toString().padLeft(2, '0')}/'
              '${selectedDate.month.toString().padLeft(2, '0')}/'
              '${selectedDate.year}',
              style: const TextStyle(
                fontSize: 22,
                color: Color(0xFF8B5CF6),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
