import 'package:app_movil_a5/components/login/cerrar_sesion.dart';
import 'package:app_movil_a5/core/app_bar_personalizada.dart';
import 'package:app_movil_a5/firebase/servicio_orden.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class ClienteDatosScreen extends StatelessWidget {
  final Map<String, dynamic> ordenInicial;
  const ClienteDatosScreen({super.key, required this.ordenInicial});

  static const _pasos = ['Recibido', 'En reparación', 'Listo', 'Entregado'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarMain(
        'BySim',
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () => cerrarSesion(context),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout, color: Colors.white, size: 28),
                  SizedBox(height: 2),
                  Text(
                    'Salir',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF5F6F9),
      body: StreamBuilder<Map<String, dynamic>?>(
        stream: OrdenService.escucharOrden(ordenInicial['docId']),
        initialData: ordenInicial,
        builder: (context, snap) {
          final orden = {...ordenInicial, ...?snap.data};

          final estado = (orden['estado'] ?? 'Recibido') as String;
          final paso = _pasos.indexOf(estado).clamp(0, 3);
          final fecha = (orden['fechaEntrega'] as Timestamp?)?.toDate();
          final hoy = DateTime.now();
          final vencida = fecha != null &&
              estado != 'Entregado' &&
              DateTime(fecha.year, fecha.month, fecha.day)
                  .isBefore(DateTime(hoy.year, hoy.month, hoy.day));
          final retrasado = orden['retrasada'] == true || vencida;
          final precio = (orden['precio'] ?? 0).toDouble();
          final anticipo = (orden['anticipo'] ?? 0).toDouble();
          final fotos = List<String>.from(orden['fotos'] ?? []);

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                'Folio ${orden['folio']}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF243B64),
                ),
              ),

              if (retrasado && estado != 'Entregado')
                Container(
                  margin: const EdgeInsets.only(top: 8, bottom: 4),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    border: Border.all(color: Colors.red),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.warning_amber_rounded, color: Colors.red),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Tu reparación presenta un pequeño retraso. Disculpa las molestias...',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 12),
              Stepper(
                physics: const NeverScrollableScrollPhysics(),
                currentStep: paso,
                controlsBuilder: (_, _) => const SizedBox.shrink(),
                steps: [
                  for (var i = 0; i < _pasos.length; i++)
                    Step(
                      title: Text(_pasos[i]),
                      content: const SizedBox.shrink(),
                      isActive: i <= paso,
                      state: i < paso ? StepState.complete : StepState.indexed,
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Calzado: ${orden['tipoCalzado']}'),
                      Text('Servicio: ${orden['servicio']}'),
                      if ((orden['descripcion'] ?? '').toString().isNotEmpty)
                        Text('Descripción: ${orden['descripcion']}'),
                      if (fecha != null)
                        Text(
                          'Entrega estimada: ${fecha.day}/${fecha.month}/${fecha.year}',
                        ),
                      const Divider(),
                      Text('Total: \$${precio.toStringAsFixed(2)}'),
                      Text('Anticipo: \$${anticipo.toStringAsFixed(2)}'),
                      Text(
                        'Pendiente: \$${(precio - anticipo).toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
              if (fotos.isNotEmpty) ...[
                const SizedBox(height: 12),
                SizedBox(
                  height: 100,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: fotos
                        .map(
                          (u) => Padding(
                            padding: const EdgeInsets.only(right: 10),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.network(
                                u,
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}