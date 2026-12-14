import 'package:material_ui/material_ui.dart';

void navegarClean(BuildContext context, Widget pantalla) {
  Navigator.pushAndRemoveUntil(
    context,
    PageRouteBuilder(
      pageBuilder: (_, _, _) => pantalla,
      transitionsBuilder: (_, animation, _, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 50),
    ),
    (route) => false,
  );
}
