import 'package:app_movil_a5/components/login/boton_login.dart';
import 'package:app_movil_a5/components/login/cuadros_texto_login.dart';
import 'package:app_movil_a5/core/app_bar_personalizada.dart';
import 'package:app_movil_a5/core/app_colors.dart';
import 'package:app_movil_a5/core/encabezados_personalizados.dart';
import 'package:app_movil_a5/core/navegacion_clean.dart';
import 'package:app_movil_a5/core/separador_textos.dart';
import 'package:app_movil_a5/screeans/modo_cliente/cliente_screen.dart';
import 'package:app_movil_a5/screeans/pantallas_app/home_main_screen.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarMain('BySim'),
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true,

      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,

          padding: const EdgeInsets.all(14),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const EncabezadosPersonalizados(
                subtitulo: 'Acceso del taller',
                titulo: 'Bienvenido Nuevamente',
                descripcion:
                    'Ingrese sus datos para acceder como administrador',
              ),

              const SizedBox(height: 25),

              CamposTextoLogin(hintText: 'Usuario', icono: Icons.person),

              const SizedBox(height: 30),

              CamposTextoLogin(
                hintText: 'Contraseña',
                esPassword: true,
                icono: Icons.lock,
              ),

              const SizedBox(height: 50),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: boton_login_scream(
                  texto: 'Iniciar Sesión',
                  color: AppColors.primaryColor,
                  onPressed: () {
                    navegarClean(context, const MainHomeScreen());
                  },
                ),
              ),

              const SizedBox(height: 35),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: SeparadorTexto(texto: '¿eres cliente?'),
              ),

              Padding(
                padding: const EdgeInsets.only(
                  bottom: 30,
                  left: 20,
                  right: 20,
                  top: 10,
                ),
                child: boton_login_scream(
                  texto: 'Consultar Reparación',
                  color: AppColors.accentColor,
                  onPressed: () {
                    navegarClean(context, const ClienteScreen());
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
