class Cliente {
  final String id;
  final String nombre;
  final String telefono;
  final String correo;

  Cliente({
    this.id = '',
    required this.nombre,
    required this.telefono,
    required this.correo,
  });

  Map<String, dynamic> toMap() => {
    'nombre': nombre,
    'telefono': telefono,
    'correo': correo,
  };

  factory Cliente.fromMap(String id, Map<String, dynamic> m) => Cliente(
    id: id,
    nombre: m['nombre'] ?? '', 
    telefono: m['telefono'] ?? '', 
    correo: m['correo'] ?? '',
    );
}
