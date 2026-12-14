import 'package:material_ui/material_ui.dart';

// ignore: camel_case_types
class boton_login_scream extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final Color color;
  final IconData? icono;

  const boton_login_scream({
    super.key,
    required this.texto,
    required this.onPressed,
    this.color = Colors.blue,
    this.icono,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icono != null) ...[
              Icon(icono),
              const SizedBox(width: 8),
            ],
            Text(
              texto,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}