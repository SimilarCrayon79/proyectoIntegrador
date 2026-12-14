import 'package:app_movil_a5/components/home/campo_texto_home.dart';
import 'package:app_movil_a5/components/modelos/cliente.dart';
import 'package:app_movil_a5/firebase/servicio_cliente.dart';
import 'package:material_ui/material_ui.dart';

Widget seccionCliente({
  required Cliente? clienteSeleccionado,
  required bool agregarNuevoCliente,
  required ValueChanged<Cliente?> seleccionarCliente,
  required VoidCallback onAgregarNuevo,
  required VoidCallback onCancelarNuevo,
  required TextEditingController nombreController,
  required TextEditingController telefonoController,
  required TextEditingController correoController,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    margin: const EdgeInsets.only(bottom: 20),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.grey.shade200),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const CircleAvatar(
              radius: 17,
              backgroundColor: Color(0xFFE9F2EF),
              child: Icon(
                Icons.people_outline,
                color: Color(0xFF438C78),
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'Información del cliente',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF243B64),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        if (!agregarNuevoCliente) ...[
          const Text(
            'Cliente existente',
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          DropdownButtonFormField<Cliente>(
            initialValue: clienteSeleccionado,
            isExpanded: true,
            decoration: InputDecoration(
              hintText: 'Selecciona un cliente',
              prefixIcon: const Icon(Icons.person_outline),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
            ),
            items: ClienteService.clientes.map((cliente) {
              return DropdownMenuItem<Cliente>(
                value: cliente,
                child: Text(
                  cliente.nombre,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            }).toList(),
            onChanged: seleccionarCliente,
          ),
          if (clienteSeleccionado != null) ...[
            const SizedBox(height: 15),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F6F9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Teléfono: ${clienteSeleccionado.telefono}',
                    style: const TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Correo: ${clienteSeleccionado.correo.isEmpty ? "No registrado" : clienteSeleccionado.correo}',
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onAgregarNuevo,
              icon: const Icon(Icons.person_add_alt_1),
              label: const Text('Agregar nuevo cliente'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF438C78),
                side: const BorderSide(
                  color: Color(0xFF438C78),
                ),
                minimumSize: const Size(double.infinity, 46),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],

        if (agregarNuevoCliente) ...[
          const Text(
            'Datos del nuevo cliente',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Color(0xFF243B64),
            ),
          ),
          const SizedBox(height: 12),
          campoTexto(
            'Nombre Completo',
            'Ingresa el nombre del cliente',
            nombreController,
            obligatorio: true,
          ),
          campoTexto(
            'Teléfono',
            'Ej. 3111234567',
            telefonoController,
            tipo: TextInputType.phone,
            obligatorio: true,
          ),
          campoTexto(
            'Correo Electrónico',
            'correo@ejemplo.com',
            correoController,
            tipo: TextInputType.emailAddress,
          ),
          const SizedBox(height: 10),
          TextButton.icon(
            onPressed: onCancelarNuevo,
            icon: const Icon(Icons.close),
            label: const Text('Cancelar nuevo cliente'),
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
          ),
        ],
      ],
    ),
  );
}
