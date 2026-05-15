import 'package:flutter/material.dart';
import '../widgets/menu_tile.dart';
import '../services/auth_service.dart';
import 'profile_screen.dart';
import 'register_student_screen.dart';
import 'list_students_screen.dart';
import 'faq_screen.dart';

class HomeScreen extends StatelessWidget {
  final AuthService authService;

  const HomeScreen({super.key, required this.authService});

  void _navigate(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Cerrar Sesión'),
        content: const Text('¿Estás seguro de que deseas cerrar sesión?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              authService.logout();
            },
            child: const Text(
              'Cerrar Sesión',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = authService.currentUser!;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF3F51B5), Color(0xFF5C6BC0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hola, ${user.name}',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user.email,
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                      CircleAvatar(
                        radius: 28,
                        backgroundColor:
                            Colors.white.withValues(alpha: 0.2),
                        child: Text(
                          user.name[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                children: [
                  MenuTile(
                    icon: Icons.person_outline,
                    title: 'Perfil',
                    subtitle: 'Ver tu información personal',
                    iconColor: const Color(0xFF3F51B5),
                    onTap: () => _navigate(
                      context,
                      ProfileScreen(user: user),
                    ),
                  ),
                  MenuTile(
                    icon: Icons.person_add_outlined,
                    title: 'Registrar Alumno',
                    subtitle: 'Añadir un nuevo alumno al sistema',
                    iconColor: const Color(0xFF26A69A),
                    onTap: () => _navigate(
                      context,
                      const RegisterStudentScreen(),
                    ),
                  ),
                  MenuTile(
                    icon: Icons.list_alt_rounded,
                    title: 'Listar Alumnos',
                    subtitle: 'Ver todos los alumnos registrados',
                    iconColor: const Color(0xFFFF7043),
                    onTap: () => _navigate(
                      context,
                      const ListStudentsScreen(),
                    ),
                  ),
                  MenuTile(
                    icon: Icons.help_outline,
                    title: 'Preguntas Frecuentes',
                    subtitle: 'Resuelve tus dudas aquí',
                    iconColor: const Color(0xFF7E57C2),
                    onTap: () => _navigate(
                      context,
                      const FaqScreen(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  MenuTile(
                    icon: Icons.logout_rounded,
                    title: 'Cerrar Sesión',
                    subtitle: 'Salir de tu cuenta',
                    iconColor: const Color(0xFFE53935),
                    onTap: () => _confirmLogout(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
