import 'package:app_movil_a5/firebase/servicio_orden.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

const estadosOrden = [
  'Recibido',
  'En reparación',
  'Listo',
  'Entregado',
  'Retrasado',
];

Color colorEstado(String e) {
  switch (e) {
    case 'En reparación':
      return Colors.orange;
    case 'Listo':
      return Colors.green;
    case 'Entregado':
      return Colors.blueGrey;
    case 'Retrasado':
      return Colors.redAccent;
    default:
      return Colors.blue;
  }
}

class HomeOrdenesScreen extends StatelessWidget {
  const HomeOrdenesScreen({super.key});

  void _detalle(BuildContext context, String id, Map<String, dynamic> o) {
    String estado = o['estado'] ?? 'Recibido';
    bool retrasado = o['retrasada'] == true;
    final fotos = List<String>.from(o['fotos'] ?? []);
    final fecha = (o['fechaEntrega'] as Timestamp?)?.toDate();
    final precio = (o['precio'] ?? 0).toDouble();
    final anticipo = (o['anticipo'] ?? 0).toDouble();

    showModalBottomSheet(
      backgroundColor: const Color(0xFFEBE7E5),
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => StatefulBuilder(
        builder: (ctx, setM) => DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.85,
          builder: (_, scroll) => ListView(
            controller: scroll,
            padding: const EdgeInsets.all(20),
            children: [
              Text(
                'Folio ${o['folio']}  •  Código ${o['codigoSeguridad']}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text('Cliente: ${o['clienteNombre']}'),
              Text('Calzado: ${o['tipoCalzado']}'),
              Text('Servicio: ${o['servicio']}'),
              if ((o['descripcion'] ?? '').toString().isNotEmpty)
                Text('Descripción: ${o['descripcion']}'),
              if (fecha != null)
                Text('Entrega: ${fecha.day}/${fecha.month}/${fecha.year}'),
              Text(
                'Total: \$${precio.toStringAsFixed(2)}  |  Anticipo: \$${anticipo.toStringAsFixed(2)}'
                '  |  Resta: \$${(precio - anticipo).toStringAsFixed(2)}',
              ),
              if ((o['observaciones'] ?? '').toString().isNotEmpty)
                Text('Observaciones: ${o['observaciones']}'),
              const SizedBox(height: 12),
              if (fotos.isNotEmpty)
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
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: estado,
                decoration: const InputDecoration(
                  labelText: 'Estado',
                  border: OutlineInputBorder(),
                ),
                items: estadosOrden
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (v) async {
                  if (v == null) return;
                  setM(() => estado = v);
                  await OrdenService.actualizar(id, {'estado': v});
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Marcar como retrasada'),
                value: retrasado,
                activeThumbColor: Colors.red,
                onChanged: (v) async {
                  setM(() => retrasado = v);
                  await OrdenService.actualizar(id, {'retrasado': v});
                },
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                icon: const Icon(Icons.delete),
                label: const Text('Eliminar orden'),
                onPressed: () async {
                  final ok = await showDialog<bool>(
                    context: ctx,
                    builder: (d) => AlertDialog(
                      title: const Text('Confirmar'),
                      content: Text('¿Eliminar la orden ${o['folio']}?'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(d, false),
                          child: const Text('Cancelar'),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(d, true),
                          child: const Text(
                            'Eliminar',
                            style: TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                    ),
                  );
                  if (ok == true) {
                    await OrdenService.eliminar(id);
                    if (ctx.mounted) Navigator.pop(ctx);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F9),
      appBar: AppBar(
        title: const Text(
          'Servicios',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF243B64),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: OrdenService.escuchar(),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData)
            return const Center(
              child: CircularProgressIndicator());
          final docs = snap.data!.docs;
          if (docs.isEmpty)
            return const Center(
              child: Text('No hay servicios registrados'));

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: docs.length,
            itemBuilder: (context, i) {
              final o = docs[i].data();
              final estado = (o['estado'] ?? 'Recibido') as String;
              return Card(
                color: const Color(0xFFF3F2F2),
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  onTap: () => _detalle(context, docs[i].id, o),
                  leading: CircleAvatar(
                    backgroundColor: colorEstado(estado)
                        .withValues(alpha: 0.15),
                    child: Icon(Icons.inventory, color: colorEstado(estado)),
                  ),
                  title: Text(
                    '${o['clienteNombre']}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text('${o['tipoCalzado']} • ${o['servicio']}'),
                  trailing: Chip(
                    label: Text(
                      estado,
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                    backgroundColor: colorEstado(estado),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
