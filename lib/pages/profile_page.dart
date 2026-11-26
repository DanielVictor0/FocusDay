
import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  final VoidCallback onLogout;

  const ProfilePage({
    super.key,
    required this.onLogout,
  });

  Future<void> confirmLogout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Sair da conta?'),
          content: const Text(
            'Você será direcionado para a tela de login. '
            'Deseja continuar?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(false);
              },
              child: const Text('Cancelar'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                Navigator.of(context).pop(true);
              },
              child: const Text('Sair'),
            ),
          ],
        );
      },
    );

    if (confirmed == true) {
      onLogout();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5FC),
      appBar: AppBar(
        title: const Text('Meu perfil'),
        backgroundColor: const Color(0xFF211A38),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const SizedBox(height: 25),

          const Center(
            child: CircleAvatar(
              radius: 48,
              backgroundColor: Color(0xFFE8DDFE),
              child: Icon(
                Icons.person,
                size: 55,
                color: Color(0xFF8B5CF6),
              ),
            ),
          ),

          const SizedBox(height: 18),

          const Center(
            child: Text(
              'Bem-vindo ao FocusDay!',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF211A38),
              ),
            ),
          ),

          const SizedBox(height: 8),

          const Center(
            child: Text(
              'Organize sua rotina e acompanhe '
              'suas atividades diárias.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),
          ),

          const SizedBox(height: 35),

          Card(
            color: Colors.white,
            child: const ListTile(
              leading: Icon(
                Icons.calendar_month,
                color: Color(0xFF8B5CF6),
              ),
              title: Text('Organização diária'),
              subtitle: Text(
                'Planeje suas tarefas e acompanhe '
                'seu progresso.',
              ),
            ),
          ),

          const SizedBox(height: 12),

          Card(
            color: Colors.white,
            child: const ListTile(
              leading: Icon(
                Icons.check_circle_outline,
                color: Color(0xFF8B5CF6),
              ),
              title: Text('Foco e produtividade'),
              subtitle: Text(
                'Mantenha suas atividades organizadas '
                'em um só lugar.',
              ),
            ),
          ),

          const SizedBox(height: 35),

          SizedBox(
            height: 52,
            child: OutlinedButton.icon(
              onPressed: () => confirmLogout(context),
              icon: const Icon(
                Icons.logout,
                color: Colors.red,
              ),
              label: const Text(
                'Sair da conta',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              'FocusDay • Organize seu dia',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
