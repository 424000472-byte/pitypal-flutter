import 'package:material_ui/material_ui.dart';
import 'theme.dart';
import 'screens/login_screen.dart';

void main() => runApp(const PityPalApp());

class PityPalApp extends StatelessWidget {
  const PityPalApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PityPal',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const LoginScreen(),
    );
  }
}
