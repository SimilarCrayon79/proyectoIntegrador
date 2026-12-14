import 'package:material_ui/material_ui.dart';

Widget tituloSeccion(String titulo, IconData icono) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, bottom: 14),
      child: Row(
        children: [
          Icon(icono, color: const Color(0xFF243B64)),
          const SizedBox(width: 10),
          Text(
            titulo,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF243B64),
            ),
          ),
        ],
      ),
    );
  }