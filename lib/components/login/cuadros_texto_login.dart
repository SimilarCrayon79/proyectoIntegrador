import 'package:material_ui/material_ui.dart';

class CamposTextoLogin extends StatelessWidget {
  final String hintText;
  final bool esPassword;
  final TextEditingController? controller;
  final IconData? icono;
  final TextInputType keyboardType;

  const CamposTextoLogin({
    super.key,
    required this.hintText,
    this.esPassword = false,
    this.controller,
    this.icono,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextField(
        controller: controller,
        obscureText: esPassword,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: icono != null ? Icon(icono) : null,
          filled: true,
          fillColor: const Color.fromARGB(255, 240, 239, 236),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}