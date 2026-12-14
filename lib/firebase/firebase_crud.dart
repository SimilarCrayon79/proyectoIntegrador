import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreCrud {
  final CollectionReference<Map<String, dynamic>> col;
  FirestoreCrud(String nombre)
      : col = FirebaseFirestore.instance.collection(nombre);

//CREAR
  Future<String> crear(Map<String, dynamic> datos) async =>
      (await col.add(datos)).id;

//LEER
  Stream<QuerySnapshot<Map<String, dynamic>>> leer() =>
      col.snapshots();

//ACTUALIZAR
  Future<void> actualizar(String id, Map<String, dynamic> datos) =>
      col.doc(id).update(datos);

//ELIMINAR
  Future<void> borrar(String id) => col.doc(id).delete();
}