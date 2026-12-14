import 'dart:convert';
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class OrdenService {
  static final _db = FirebaseFirestore.instance;

  static Future<int> _siguienteFolio() {
    final ref = _db.collection('contadores').doc('ordenes');
    return _db.runTransaction((tx) async {
      final snap = await tx.get(ref);
      final folio = ((snap.data()?['ultimo'] ?? 0) as int) + 1;
      tx.set(ref, {'ultimo': folio});
      return folio;
    });
  }

  static const _cloudName = 'apoyfcrv';
  static const _preset = 'twsaq91p';
  static Future<List<String>> _subirFotos(int folio, List<XFile> fotos) async {
    final uri = Uri.parse(
      'https://api.cloudinary.com/v1_1/$_cloudName/image/upload',
    );
    final urls = <String>[];
    for (final foto in fotos) {
      final req = http.MultipartRequest('POST', uri)
        ..fields['upload_preset'] = _preset
        ..fields['folder'] = 'bysim/ordenes/$folio'
        ..files.add(await http.MultipartFile.fromPath('file', foto.path));
      final res = await req.send();
      final body = await res.stream.bytesToString();
      if (res.statusCode != 200) {
        throw Exception('Error al subir imagen: $body');
      }
      urls.add(jsonDecode(body)['secure_url'] as String);
    }
    return urls;
  }

  static Future<Map<String, dynamic>> registrar({
    required String clienteId,
    required String clienteNombre,
    required String tipoCalzado,
    required String servicio,
    required String descripcion,
    required DateTime fechaEntrega,
    required double precio,
    required double anticipo,
    required String observaciones,
    required List<XFile> fotos,
  }) async {
    final folio = await _siguienteFolio();
    final codigo = (1000 + Random.secure().nextInt(9000)).toString();
    final urls = await _subirFotos(folio, fotos);

    await _db.collection('ordenes').add({
      'folio': folio,
      'codigoSeguridad': codigo,
      'clienteId': clienteId,
      'clienteNombre': clienteNombre,
      'tipoCalzado': tipoCalzado,
      'servicio': servicio,
      'descripcion': descripcion,
      'fechaEntrega': Timestamp.fromDate(fechaEntrega),
      'precio': precio,
      'anticipo': anticipo,
      'observaciones': observaciones,
      'fotos': urls,
      'estado': 'Recibido',
      'creado': FieldValue.serverTimestamp(),
    });

    return {'folio': folio, 'codigo': codigo};
  }

  static final _col = _db.collection('ordenes');

  // LEER
  static Stream<QuerySnapshot<Map<String, dynamic>>> escuchar() =>
      _col.orderBy('folio', descending: true).snapshots();

  // ACTUALIZAR
  static Future<void> actualizar(String id, Map<String, dynamic> datos) =>
      _col.doc(id).update(datos);

  // ELIMINAR
  static Future<void> eliminar(String id) => _col.doc(id).delete();

  // folio y codigo (modo cliente)
  static Future<Map<String, dynamic>?> consultar(
    int folio,
    String codigo,
  ) async {
    final q = await _col
        .where('folio', isEqualTo: folio)
        .where('codigoSeguridad', isEqualTo: codigo)
        .limit(1)
        .get();
    if (q.docs.isEmpty) return null;
    return {...q.docs.first.data(), 'docId': q.docs.first.id};
  }

  static Stream<Map<String, dynamic>?> escucharOrden(String docId) =>
      _col.doc(docId).snapshots().map((s) => s.data());
}
