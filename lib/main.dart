import 'package:app_movil_a5/screeans/login/login_screen.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async { 
  WidgetsFlutterBinding.ensureInitialized();

  //FIREBASE
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  //CRASHLYTICS
  //FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
  //ANALYTICS
  final FirebaseAnalytics analytics = FirebaseAnalytics.instance;
  await analytics.logEvent(name: 'prueba',
  parameters: {'timestamp' :DateTime.now().toIso8601String()});

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: const LoginScreen(
        ),
      )
    );
  }
}
