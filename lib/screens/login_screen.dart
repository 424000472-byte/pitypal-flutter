import 'package:material_ui/material_ui.dart';
import '../theme.dart';
import 'main_shell.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  void _logIn() {
    // Stage 1: only checks for empty fields. Real account check comes later.
    if (!_formKey.currentState!.validate()) return;
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (_) => const MainShell()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              const SizedBox(height: 32),
              Center(child: Image.asset('assets/logo.png', width: 96)),
              const SizedBox(height: 16),
              Center(child: Text('PityPal', style: heading(28))),
              const Center(
                child: Text('Log in to track your wishes',
                    style: TextStyle(color: AppColors.subtext)),
              ),
              const SizedBox(height: 24),
              TextFormField(
                decoration: const InputDecoration(labelText: 'Username'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Enter your username' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enter your password' : null,
              ),
              const SizedBox(height: 24),
              FilledButton(onPressed: _logIn, child: const Text('Log In')),
              TextButton(
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SignupScreen())),
                child: const Text('New here? Sign up',
                    style: TextStyle(color: AppColors.text)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
