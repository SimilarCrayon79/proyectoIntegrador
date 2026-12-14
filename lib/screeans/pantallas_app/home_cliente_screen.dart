import 'package:app_movil_a5/components/modelos/cliente.dart';
import 'package:app_movil_a5/core/app_colors.dart';
import 'package:app_movil_a5/firebase/servicio_cliente.dart';
import 'package:material_ui/material_ui.dart';

class HomeClienteScreen extends StatelessWidget {
  const HomeClienteScreen({super.key});

  Future<void> _formulario(BuildContext context, {Cliente? cliente}) async {
    final nombre = TextEditingController(text: cliente?.nombre);
    final tel = TextEditingController(text: cliente?.telefono);
    final correo = TextEditingController(text: cliente?.correo);

    await showDialog(
      context: context,
      builder: (d) => AlertDialog(
        title: Text(cliente == null ? 'Nuevo cliente' : 'Editar cliente'),
        content: SingleChildScrollView(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextField(controller: nombre, decoration: const InputDecoration(labelText: 'Nombre')),
            TextField(controller: tel, keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Teléfono')),
            TextField(controller: correo, keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Correo')),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(d), child: const Text('Cancelar')),
          ElevatedButton(
            onPressed: () async {
              if (nombre.text.trim().isEmpty || tel.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('Nombre y teléfono son obligatorios'),
                    backgroundColor: AppColors.errorColor));
                return;
              }
              final nuevo = Cliente(
                id: cliente?.id ?? '',
                nombre: nombre.text.trim(),
                telefono: tel.text.trim(),
                correo: correo.text.trim(),
              );
              Navigator.pop(d);
              if (cliente == null) {
                await ClienteService.agregarCliente(nuevo);
              } else {
                await ClienteService.actualizarCliente(nuevo);
              }
            },
            child: const Text('Guardar'),
          ),
        ],
      ),
    );
  }

  Future<bool> _confirmar(BuildContext context, String texto) async {
    return await showDialog<bool>(
          context: context,
          builder: (d) => AlertDialog(
            title: const Text('Confirmar'),
            content: Text(texto),
            actions: [
              TextButton(onPressed: () => Navigator.pop(d, false), child: const Text('Cancelar')),
              TextButton(
                onPressed: () => Navigator.pop(d, true),
                child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F9),
      appBar: AppBar(
        title: const Text('Clientes Registrados',
            style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF243B64))),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        onPressed: () => _formulario(context),
        child: const Icon(Icons.person_add, color: Colors.white),
      ),
      body: StreamBuilder<List<Cliente>>(
        stream: ClienteService.escuchar(),
        builder: (context, snap) {
          if (snap.hasError) return Center(child: Text('Error: ${snap.error}'));
          if (!snap.hasData) return const Center(child: CircularProgressIndicator());
          final lista = snap.data!;
          if (lista.isEmpty) return const Center(child: Text('No hay clientes registrados'));

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: lista.length,
            itemBuilder: (context, i) {
              final c = lista[i];
              return Dismissible(
                key: ValueKey(c.id),
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.delete, color: Colors.white),
                ),
                confirmDismiss: (_) => _confirmar(context, '¿Eliminar a ${c.nombre}?'),
                onDismissed: (_) => ClienteService.eliminarCliente(c.id),
                child: Card(
                  color: const Color(0xFFF3F2F2),
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Color(0xFFE9EFF8),
                      child: Icon(Icons.person_2, color: Color(0xFF243B64)),
                    ),
                    title: Text(c.nombre, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${c.telefono}\n${c.correo}'),
                    isThreeLine: c.correo.isNotEmpty,
                    trailing: IconButton(
                      icon: const Icon(Icons.edit, color: Color(0xFF243B64)),
                      onPressed: () => _formulario(context, cliente: c),
                    ),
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