import 'package:app_movil_a5/components/home/botones_home.dart';
import 'package:material_ui/material_ui.dart';

class BarraBotonesHome extends StatelessWidget {
  final int currentIndex;
  final Function(int) onChanged;

  const BarraBotonesHome({
    super.key,
    required this.currentIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 25),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 228, 228, 228),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [BoxShadow(blurRadius: 30, color: Colors.black12)],
      ),
      child: Row(
        children: [
          boton_simetrico(
            Icons.home,
            'Inicio',
            () => onChanged(0),
            seleccionado: currentIndex == 0,
          ),
          boton_simetrico(
            Icons.person,
            'Clientes',
            () => onChanged(1),
            seleccionado: currentIndex == 1,
          ),
          boton_simetrico(
            Icons.add,
            'Nueva Orden',
            () => onChanged(2),
            seleccionado: currentIndex == 2,
          ),
          boton_simetrico(
            Icons.list_alt,
            'Órdenes',
            () => onChanged(3),
            seleccionado: currentIndex == 3,
          ),
        ],
      ),
    );
  }
}
