import 'package:material_ui/material_ui.dart';

// ignore: non_constant_identifier_names
Widget boton_simetrico(
  IconData icono,
  String texto,
  VoidCallback alPresionar, {
  bool seleccionado = false,
}) {
  return Expanded(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: ElevatedButton(
        onPressed: alPresionar,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            vertical: 10,
            horizontal: 2,
          ),
          backgroundColor:
              seleccionado ? Colors.blue : Colors.grey.shade200,
          foregroundColor:
              seleccionado ? Colors.white : Colors.black87,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icono, size: 28),
            const SizedBox(height: 4),
            Text(
              texto,
              style: const TextStyle(fontSize: 11),
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );
}