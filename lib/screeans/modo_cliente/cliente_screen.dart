import 'package:app_movil_a5/components/login/boton_login.dart';
import 'package:app_movil_a5/components/login/cuadros_texto_login.dart';
import 'package:app_movil_a5/core/app_bar_personalizada.dart';
import 'package:app_movil_a5/core/app_colors.dart';
import 'package:app_movil_a5/core/encabezados_personalizados.dart';
import 'package:app_movil_a5/core/navegacion_clean.dart';
import 'package:app_movil_a5/core/separador_textos.dart';
import 'package:app_movil_a5/firebase/servicio_orden.dart';
import 'package:app_movil_a5/screeans/modo_cliente/cliente_datos_screen.dart';
import 'package:app_movil_a5/screeans/login/login_screen.dart';
import 'package:material_ui/material_ui.dart';

class ClienteScreen extends StatefulWidget {
  const ClienteScreen({super.key});

  @override
  State<ClienteScreen> createState() => _ClienteScreenState();
}

class _ClienteScreenState extends State<ClienteScreen> {
  final TextEditingController folioCtrl = TextEditingController();
  final TextEditingController codigoCtrl = TextEditingController();
  bool cargando = false;

  @override
  void dispose() {
    folioCtrl.dispose();
    codigoCtrl.dispose();
    super.dispose();
  }

  void _aviso(String texto) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(texto), backgroundColor: AppColors.errorColor),
    );
  }

  Future<void> consultar() async {
    final folio = int.tryParse(folioCtrl.text.trim());
    final codigo = codigoCtrl.text.trim();

    if (folio == null || codigo.isEmpty) {
      _aviso('Ingrese el folio y el código de seguridad');
      return;
    }

    setState(() => cargando = true);
    try {
      final orden = await OrdenService.consultar(folio, codigo);
      if (!mounted) return;
      if (orden == null) {
        _aviso('Folio o código incorrecto');
      } else {
        navegarClean(context, ClienteDatosScreen(ordenInicial: orden));
      }
    } catch (e) {
      if (mounted) _aviso('Error al consultar: $e');
    } finally {
      if (mounted) setState(() => cargando = false);
    }
  }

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
                subtitulo: 'Acceso De Clientes',
                titulo: 'Consulta Tu Reparación',
                descripcion:
                    'Ingresa el folio y el código de seguridad para visualizar el estado de su reparación',
              ),

              const SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: CamposTextoLogin(
                  controller: folioCtrl,
                  hintText: 'Folio de servicio',
                  icono: Icons.security_update,
                  keyboardType: TextInputType.number,
                ),
              ),

              CamposTextoLogin(
                controller: codigoCtrl,
                hintText: 'Código de seguridad',
                icono: Icons.security,
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 50),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: boton_login_scream(
                  texto: cargando ? 'Consultando...' : 'Ingresar',
                  color: AppColors.primaryColor,
                  onPressed:(){
                    if (!cargando) consultar();
                  }
                ),
              ),

              const SizedBox(height: 35),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: SeparadorTexto(texto: 'Modo Administrador'),
              ),

              Padding(
                padding: const EdgeInsets.only(
                  bottom: 30,
                  left: 20,
                  right: 20,
                  top: 10,
                ),
                child: boton_login_scream(
                  texto: 'Modo Administrador',
                  color: AppColors.accentColor,
                  onPressed: () {
                    navegarClean(context, const LoginScreen());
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