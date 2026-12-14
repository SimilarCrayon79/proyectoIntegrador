import 'package:material_ui/material_ui.dart';

class EncabezadosPersonalizados extends StatelessWidget {
  final String subtitulo;
  final String titulo;
  final String descripcion;

  const EncabezadosPersonalizados({
    super.key,
    required this.subtitulo,
    required this.titulo,
    required this.descripcion,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          child: Text(
            subtitulo.toUpperCase(),
            style: const TextStyle(
              fontSize: 13,
              letterSpacing: 4,
              fontWeight: FontWeight.bold,
              color: Color(0xFFA77325),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Text(
            titulo.toUpperCase(),
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.bold,
              letterSpacing: 3,
            ),
          ),
        ),
        const SizedBox(height: 25),
        SizedBox(
          width: double.infinity,
          child: Text(
            descripcion,
            style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic),
          ),
        ),
      ],
    );
  }
}
