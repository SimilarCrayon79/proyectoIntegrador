import 'package:app_movil_a5/core/navegacion_clean.dart';
import 'package:app_movil_a5/screeans/login/login_screen.dart';
import 'package:material_ui/material_ui.dart';

void cerrarSesion(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text(
        'Cerrar Sesión',
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: const Text(
        '¿Estás seguro de que deseas salir?',
        textAlign: TextAlign.center,
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        OutlinedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color.fromARGB(255, 68, 2, 2),
          ),
          child: const Text('Cancelar'),
        ),
        ElevatedButton(
          onPressed: () {
            navegarClean(context, const LoginScreen());
          },
          style: ElevatedButton.styleFrom(
            foregroundColor: const Color.fromARGB(255, 1, 73, 4),
          ),
          child: const Text('Salir'),
        ),
      ],
    ),
  );
}
