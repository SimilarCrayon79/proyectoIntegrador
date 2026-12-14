import 'package:app_movil_a5/components/modelos/cliente.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ClienteService {
  static final _col = FirebaseFirestore.instance.collection('clientes');
  static List<Cliente> clientes = [];

  // leer
  static Future<void> cargarClientes() async{
    final snap = await _col.orderBy('nombre').get();
    clientes = snap.docs.map((d) => Cliente.fromMap(d.id, d.data())).toList();
  }

  // crear
  static Future<Cliente> agregarCliente(Cliente c) async {
    final ref = await _col.add(c.toMap());
    final nuevo = Cliente(
        id: ref.id, nombre: c.nombre, telefono: c.telefono, correo: c.correo);
    clientes.add(nuevo);
    return nuevo;
  }

  // actualizar
  static Future<void> actualizarCliente(Cliente c) async {
    await _col.doc(c.id).update(c.toMap());
    final i = clientes.indexWhere((x) => x.id == c.id);
    if (i != -1) clientes[i] = c;
  }

  // eliminar
  static Future<void> eliminarCliente(String id) async {
    await _col.doc(id).delete();
    clientes.removeWhere((x) => x.id == id);
  }

  static Stream<List<Cliente>> escuchar() => _col.orderBy('nombre').snapshots().map(
    (s) => s.docs.map((d) => Cliente.fromMap(d.id, d.data())).toList());
}