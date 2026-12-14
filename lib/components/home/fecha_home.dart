import 'package:material_ui/material_ui.dart';

Future<void> seleccionarFecha(
  BuildContext context,
  Function(DateTime) onFechaSeleccionada,
) async {
  final DateTime? fecha = await showDatePicker(
    context: context,
    initialDate: DateTime.now().add(const Duration(days: 1)),
    firstDate: DateTime.now(),
    lastDate: DateTime.now().add(const Duration(days: 365)),
    builder: (context, child) {
      return Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF243B64)),
        ),
        child: child!,
      );
    },
  );

  if (fecha != null) {
    onFechaSeleccionada(fecha);
  }
}

Widget campoFecha(
  BuildContext context,
  DateTime? fechaEntrega,
  Function(DateTime) onFechaSeleccionada,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'Fecha Estimada De Entrega *',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 8),
      InkWell(
        onTap: () => seleccionarFecha(context, onFechaSeleccionada),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE0E4EA)),
          ),
          child: Row(
            children: [
              const Icon(Icons.calendar_month, color: Color(0xFF243B64)),
              const SizedBox(width: 12),
              Text(
                fechaEntrega == null
                    ? 'Seleccionar fecha'
                    : '${fechaEntrega.day.toString().padLeft(2, '0')}/${fechaEntrega.month.toString().padLeft(2, '0')}/${fechaEntrega.year}',
                style: const TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
