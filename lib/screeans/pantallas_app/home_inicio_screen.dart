import 'package:app_movil_a5/firebase/servicio_orden.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:material_ui/material_ui.dart';

class HomeInicioScreen extends StatelessWidget {
  const HomeInicioScreen({super.key});

  static const _estados = ['Recibido', 'En reparación', 'Listo', 'Entregado'];

  Color _color(String e) {
    switch (e) {
      case 'En reparación':
        return Colors.orange;
      case 'Listo':
        return Colors.green;
      case 'Entregado':
        return Colors.blueGrey;
      default:
        return Colors.blue;
    }
  }

  DateTime _soloFecha(DateTime d) => DateTime(d.year, d.month, d.day);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F9),
      appBar: AppBar(
        title: const Text(
          'Pantalla De Inicio',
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
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final ordenes = snap.data!.docs.map((d) => d.data()).toList();
          final hoy = _soloFecha(DateTime.now());

          // Conteo por estado
          final conteo = {for (final e in _estados) e: 0};
          //int retrasadas = 0;
          //double porCobrar = 0;
          final proximas = <Map<String, dynamic>>[];

          for (final o in ordenes) {
            final estado = (o['estado'] ?? 'Recibido') as String;
            conteo[estado] = (conteo[estado] ?? 0) + 1;
            if (estado == 'Entregado') continue;
            final fecha = (o['fechaEntrega'] as Timestamp?)?.toDate();
            if (fecha != null) {
              final dias = _soloFecha(fecha).difference(hoy).inDays;
              if (dias >= 0 && dias <= 3) proximas.add(o);
            }
          }

          proximas.sort((a, b) => (a['fechaEntrega'] as Timestamp)
              .compareTo(b['fechaEntrega'] as Timestamp));
          final recientes = ordenes.take(5).toList(); // ya vienen por folio desc

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const SizedBox(height: 20),
              const _Titulo('Órdenes por estado'),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: _estados
                    .map((e) => SizedBox(
                          width: (MediaQuery.of(context).size.width - 42) / 2,
                          child: _Tarjeta(
                            titulo: e,
                            valor: '${conteo[e]}',
                            icono: Icons.circle,
                            color: _color(e),
                          ),
                        ))
                    .toList(),
              ),

              // PRÓXIMAS ENTREGAS
              const SizedBox(height: 20),
              const _Titulo('Próximas Entregas'),
              if (proximas.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text('No hay entregas próximas'),
                )
              else
                ...proximas.map((o) {
                  final f = (o['fechaEntrega'] as Timestamp).toDate();
                  final esHoy = _soloFecha(f) == hoy;
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: Icon(Icons.event,
                          color: esHoy ? Colors.red : const Color(0xFF243B64)),
                      title: Text('Folio ${o['folio']} • ${o['clienteNombre']}'),
                      subtitle: Text('${o['servicio']}'),
                      trailing: Text(
                        esHoy ? 'HOY' : '${f.day}/${f.month}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: esHoy ? Colors.red : null,
                        ),
                      ),
                    ),
                  );
                }),

              // RECIENTES
              const SizedBox(height: 20),
              const _Titulo('Últimas órdenes'),
              if (recientes.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text('Aún no hay órdenes'),
                )
              else
                ...recientes.map((o) {
                  final estado = (o['estado'] ?? 'Recibido') as String;
                  return Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      title: Text('Folio ${o['folio']} • ${o['clienteNombre']}'),
                      subtitle: Text('${o['tipoCalzado']} • ${o['servicio']}'),
                      trailing: Chip(
                        label: Text(estado,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 11)),
                        backgroundColor: _color(estado),
                      ),
                    ),
                  );
                }),
              const SizedBox(height: 20),
            ],
          );
        },
      ),
    );
  }
}

class _Titulo extends StatelessWidget {
  final String texto;
  const _Titulo(this.texto);

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          texto,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF243B64),
          ),
        ),
      );
}

class _Tarjeta extends StatelessWidget {
  final String titulo;
  final String valor;
  final IconData icono;
  final Color color;
  const _Tarjeta({
    required this.titulo,
    required this.valor,
    required this.icono,
    required this.color,
  });

  @override
  Widget build(BuildContext context) => Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(icono, color: color, size: 28),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(valor,
                        style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: color)),
                    Text(titulo, style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}