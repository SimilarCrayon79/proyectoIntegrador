import 'package:app_movil_a5/core/app_colors.dart';
import 'package:material_ui/material_ui.dart';

AppBar appBarMain(String titulo, {List<Widget>? actions,}) {
  return AppBar(
    toolbarHeight: 100,
    backgroundColor: AppColors.primaryColor,
    foregroundColor: Colors.white,
    title: Text(
      titulo,
      style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
    ),
    actions: actions,
  );
}
