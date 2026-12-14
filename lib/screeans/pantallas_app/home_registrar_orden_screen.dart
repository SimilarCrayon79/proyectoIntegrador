import 'package:app_movil_a5/components/home/campo_seleccionado_home.dart';
import 'package:app_movil_a5/components/home/campo_texto_home.dart';
import 'package:app_movil_a5/components/home/datos_formularios.dart';
import 'package:app_movil_a5/components/home/fecha_home.dart';
import 'package:app_movil_a5/components/home/seleccion_fotografias.dart';
import 'package:app_movil_a5/components/home/seleccionar_cliente.dart';
import 'package:app_movil_a5/components/home/titulos_home.dart';
import 'package:app_movil_a5/components/modelos/cliente.dart';
import 'package:app_movil_a5/firebase/servicio_cliente.dart';
import 'package:app_movil_a5/core/app_colors.dart';
import 'package:app_movil_a5/firebase/servicio_orden.dart';
import 'package:material_ui/material_ui.dart';

class HomeRegistrarOrdenScreen extends StatefulWidget {
  const HomeRegistrarOrdenScreen({super.key});

  @override
  State<HomeRegistrarOrdenScreen> createState() =>
      _HomeRegistrarOrdenScreenState();
}

class _HomeRegistrarOrdenScreenState extends State<HomeRegistrarOrdenScreen> {
  // Controladores del texto
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController telefonoController = TextEditingController();
  final TextEditingController correoController = TextEditingController();
  final TextEditingController descripcionController = TextEditingController();
  final TextEditingController precioController = TextEditingController();
  final TextEditingController anticipoController = TextEditingController();
  final TextEditingController observacionesController = TextEditingController();

  // Modelo del cliente
  Cliente? clienteSeleccionado;
  bool agregarNuevoCliente = false;

  // Datos de servicio
  String? tipoCalzado;
  String? servicioRequerido;
  DateTime? fechaEntrega;

  bool guardando = false;
  @override
  void initState() {
    super.initState();
    ClienteService.cargarClientes().then((_) {
      if (mounted) setState(() {});
    });
  }

  void seleccionarCliente(Cliente? cliente) {
    setState(() {
      clienteSeleccionado = cliente;
      agregarNuevoCliente = false;
      if (cliente != null) {
        nombreController.text = cliente.nombre;
        telefonoController.text = cliente.telefono;
        correoController.text = cliente.correo;
      }
    });
  }

  void mostrarNuevoCliente() {
    setState(() {
      clienteSeleccionado = null;
      agregarNuevoCliente = true;
      nombreController.clear();
      telefonoController.clear();
      correoController.clear();
    });
  }

  void cancelarNuevoCliente() {
    setState(() {
      agregarNuevoCliente = false;
      nombreController.clear();
      telefonoController.clear();
      correoController.clear();
    });
  }

  @override
  void dispose() {
    nombreController.dispose();
    telefonoController.dispose();
    correoController.dispose();
    descripcionController.dispose();
    precioController.dispose();
    anticipoController.dispose();
    observacionesController.dispose();
    super.dispose();
  }

  void limpiarFormulario() {
    nombreController.clear();
    telefonoController.clear();
    correoController.clear();
    descripcionController.clear();
    precioController.clear();
    anticipoController.clear();
    observacionesController.clear();
    setState(() {
      clienteSeleccionado = null;
      agregarNuevoCliente = false;
      tipoCalzado = null;
      servicioRequerido = null;
      fechaEntrega = null;
      fotografias.clear();
    });
  }

  Future<void> registrarOrden() async {
    // Validar cliente
    if (agregarNuevoCliente) {
      if (nombreController.text.trim().isEmpty ||
          telefonoController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Complete los datos del cliente'),

            backgroundColor: AppColors.errorColor,
          ),
        );
        return;
      }
    } else if (clienteSeleccionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Seleccione un cliente'),
          backgroundColor: AppColors.errorColor,
        ),
      );
      return;
    }

    // Validar servicio
    if (tipoCalzado == null ||
        servicioRequerido == null ||
        fechaEntrega == null ||
        fotografias.isEmpty ||
        precioController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Complete los campos obligatorios del servicio'),
          backgroundColor: AppColors.errorColor,
        ),
      );
      return;
    }

    // ************************REGISTRAR NUEVO CLIENTE********************************************
    if (guardando) return;
    setState(() => guardando = true);

    try {
      Cliente cliente;
      if (agregarNuevoCliente) {
        cliente = await ClienteService.agregarCliente(Cliente(
          nombre: nombreController.text.trim(),
          telefono: telefonoController.text.trim(),
          correo: correoController.text.trim(),
        ));
      } else {
        cliente = clienteSeleccionado!;
      }

      final resultado = await OrdenService.registrar(
        clienteId: cliente.id,
        clienteNombre: cliente.nombre,
        tipoCalzado: tipoCalzado!,
        servicio: servicioRequerido!,
        descripcion: descripcionController.text.trim(),
        fechaEntrega: fechaEntrega!,
        precio: double.tryParse(precioController.text.trim()) ?? 0,
        anticipo: double.tryParse(anticipoController.text.trim()) ?? 0,
        observaciones: observacionesController.text.trim(),
        fotos: List.of(fotografias),
      );

      if (!mounted) return;
      setState(() => guardando = false);

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
          content: Text(
            'Registro exitoso\n\nFolio: ${resultado['folio']}\n'
            'Código de seguridad: ${resultado['codigo']}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18),
          ),
          actions: [
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Navigator.pop(dialogContext);
                  limpiarFormulario();
                },
                child: const Text('Aceptar'),
              ),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => guardando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al registrar: $e'),
          backgroundColor: AppColors.errorColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F9),
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text(
          'Registrar Nueva Orden',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF243B64),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // INFORMACIÓN DEL CLIENTE
              seccionCliente(
                clienteSeleccionado: clienteSeleccionado,
                agregarNuevoCliente: agregarNuevoCliente,
                seleccionarCliente: seleccionarCliente,
                onAgregarNuevo: mostrarNuevoCliente,
                onCancelarNuevo: cancelarNuevoCliente,
                nombreController: nombreController,
                telefonoController: telefonoController,
                correoController: correoController,
              ),
              // DATOS DEL SERVICIO
              tituloSeccion('Datos del servicio', Icons.build_circle_outlined),
              campoSeleccion(
                'Tipo De Calzado',
                'Selecciona el tipo de calzado',
                tipoCalzado,
                tiposCalzado,
                (valor) {
                  setState(() {
                    tipoCalzado = valor;
                  });
                },
              ),
              campoSeleccion(
                'Servicio Requerido',
                'Selecciona el servicio',
                servicioRequerido,
                servicios,
                (valor) {
                  setState(() {
                    servicioRequerido = valor;
                  });
                },
              ),
              campoTexto(
                'Descripción Del Problema',
                'Describe la reparación que se necesita...',
                descripcionController,
                maxLineas: 3,
              ),
              campoFecha(context, fechaEntrega, (fecha) {
                setState(() {
                  fechaEntrega = fecha;
                });
              }),
              seccionFotografias(context, () => setState(() {})),
              tituloSeccion('Información De Pago', Icons.payments_outlined),
              campoTexto(
                'Precio Total',
                'Ej. 350.00',
                precioController,
                tipo: const TextInputType.numberWithOptions(decimal: true),
                obligatorio: true,
              ),
              campoTexto(
                'Anticipo',
                'Ej. 100.00',
                anticipoController,
                tipo: const TextInputType.numberWithOptions(decimal: true),
              ),
              campoTexto(
                'Observaciones',
                'Información adicional...',
                observacionesController,
                maxLineas: 3,
              ),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: guardando ? null : registrarOrden,
                  icon: guardando 
                  ? const SizedBox(width: 18, height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                  : const Icon(Icons.save),
                  label: Text(guardando ? 'Guardando...' : 'Registrar servicio',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF243B64),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
