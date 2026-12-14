import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

final ImagePicker picker = ImagePicker();
List<XFile> fotografias = [];

Future<void> seleccionarFotografias() async {
  final List<XFile> imagenes = await picker.pickMultiImage();
  if (imagenes.isNotEmpty) {
    fotografias.addAll(imagenes);
  }
}

// Tomar una fotografía con la cámara
Future<void> tomarFotografia() async {
  final XFile? imagen = await picker.pickImage(
    source: ImageSource.camera,
    imageQuality: 85,
  );
  if (imagen != null) {
    fotografias.add(imagen);
  }
}

// Eliminar fotografía
void eliminarFotografia(int index) {
  fotografias.removeAt(index);
}

// Menú para elegir el origen de las fotografías
void mostrarOpcionesFotografia(
  BuildContext context,
  VoidCallback actualizarPantalla,
) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Agregar fotografías',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF243B64),
                ),
              ),
              const SizedBox(height: 20),
              
              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE9EFF8),
                  child: Icon(Icons.photo_library, color: Color(0xFF243B64)),
                ),
                title: const Text('Galería'),
                subtitle: const Text(
                  'Seleccionar varias fotografías desde galería',
                ),
                onTap: () async {
                  Navigator.pop(context);
                  try {
                    await seleccionarFotografias();
                    actualizarPantalla();
                  } catch (e) {
                    debugPrint('Error al seleccionar imágenes: $e');
                  }
                },
              ),
              const Divider(),

              ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE9EFF8),
                  child: Icon(Icons.camera_alt, color: Color(0xFF243B64)),
                ),
                title: const Text('Cámara'),
                subtitle: const Text('Abrir la cámara del dispositivo'),
                onTap: () async {
                  Navigator.pop(context);
                  try {
                    await tomarFotografia();
                    actualizarPantalla();
                  } catch (e) {
                    debugPrint('Error al tomar fotografía: $e');
                  }
                },
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      );
    },
  );
}

// SECCIÓN DE FOTOGRAFÍAS
Widget seccionFotografias(
  BuildContext context,
  VoidCallback actualizarPantalla,
) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const SizedBox(height: 10),
      const Text(
        'Fotografías Del Calzado *',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
      const SizedBox(height: 15),
      
      // Boton agregar
      OutlinedButton.icon(
        onPressed: () {
          mostrarOpcionesFotografia(context, actualizarPantalla);
        },
        icon: const Icon(Icons.add_a_photo),
        label: const Text('Agregar fotografías'),
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF243B64),
          minimumSize: const Size(double.infinity, 48),
          side: const BorderSide(color: Color(0xFF243B64)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      // Vistas de la foto
      if (fotografias.isNotEmpty) ...[
        const SizedBox(height: 12),
        SizedBox(
          height: 105,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: fotografias.length,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 12),
                    width: 95,
                    height: 95,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: FileImage(File(fotografias[index].path)),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  // BOTÓN ELIMINAR
                  Positioned(
                    right: 8,
                    top: 3,
                    child: GestureDetector(
                      onTap: () {
                        eliminarFotografia(index);
                        actualizarPantalla();
                      },
                      child: const CircleAvatar(
                        radius: 12,
                        backgroundColor: Colors.red,
                        child: Icon(Icons.close, size: 15, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    ],
  );
}
