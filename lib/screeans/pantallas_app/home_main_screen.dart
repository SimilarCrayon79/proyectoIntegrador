import 'package:app_movil_a5/components/home/barra_botones_home.dart';
import 'package:app_movil_a5/components/login/cerrar_sesion.dart';
import 'package:app_movil_a5/core/app_bar_personalizada.dart';
import 'package:app_movil_a5/screeans/pantallas_app/home_cliente_screen.dart';
import 'package:app_movil_a5/screeans/pantallas_app/home_inicio_screen.dart';
import 'package:app_movil_a5/screeans/pantallas_app/home_ordenes_screen.dart';
import 'package:app_movil_a5/screeans/pantallas_app/home_registrar_orden_screen.dart';
import 'package:material_ui/material_ui.dart';

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int paginaActual = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarMain(
        'BySim',
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: InkWell(
              onTap: () => cerrarSesion(context),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.logout, color: Colors.white, size: 28),
                  SizedBox(height: 2),
                  Text(
                    'Salir',
                    style: TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      backgroundColor: const Color(0xFFF5F6F9),
      body: IndexedStack(
        index: paginaActual,
        children: const [
          HomeInicioScreen(),
          HomeClienteScreen(),
          HomeRegistrarOrdenScreen(),
          HomeOrdenesScreen(),
        ],
      ),
      bottomNavigationBar: BarraBotonesHome(
        currentIndex: paginaActual,
        onChanged: (index) {
          setState(() {
            paginaActual = index;
          });
        },
      ),
    );
  }
}
