import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../core/widgets/custom_textfield.dart';
import '../../../app/routes.dart';
import '../controllers/auth_controller.dart';
import '../../../core/widgets/app_dialog.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final AuthController authController = AuthController();
  bool _obscurePassword = true;

  Future<void> signInWithGoogle() async {
    final navigator = Navigator.of(context);
    try {
      final role = await authController.signInWithGoogle(promptChooser: true);
      if (!mounted) return;

      if (role == 'Patient') {
        navigator.pushReplacementNamed(Routes.patientNav);
      } else if (role == 'Pharmacy') {
        navigator.pushReplacementNamed(Routes.pharmacyNav);
      } else if (role == 'Admin') {
        navigator.pushReplacementNamed(Routes.adminNav);
      }
    } catch (e) {
      if (!mounted) return;
      await showErrorDialog(context, title: 'Google Sign-in Failed', error: e);
    }
  }

  void login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;
    final navigator = Navigator.of(context);

    try {
      final role = await authController.login(
        email: email,
        password: password,
      );

      // Navigate based on role
      if (!mounted) return;

      if (role == 'Patient') {
        navigator.pushReplacementNamed(Routes.patientNav);
      } else if (role == 'Pharmacy') {
        navigator.pushReplacementNamed(Routes.pharmacyNav);
      } else if (role == 'Admin') {
        navigator.pushReplacementNamed(Routes.adminNav);
      }
    } catch (e) {
      if (!mounted) return;
      await showErrorDialog(context, title: 'Login Failed', error: e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Felagi Login')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            const Text(
              'Welcome to Felagi',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 30),
            CustomTextField(
              hintText: 'Email',
              controller: emailController,
            ),
            const SizedBox(height: 15),
            CustomTextField(
              hintText: 'Password',
              obscureText: _obscurePassword,
              controller: passwordController,
              suffixIcon: IconButton(
                icon: Icon(
                    _obscurePassword ? Icons.visibility : Icons.visibility_off),
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
              ),
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, Routes.forgotPassword);
                },
                child: const Text('Forgot Password?'),
              ),
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: 'Login',
              onPressed: login,
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              icon: Image.asset(
                'assets/images/google_logo.png',
                height: 20,
                width: 20,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.login),
              ),
              label: const Text('Sign in with Google'),
              onPressed: signInWithGoogle,
            ),
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, Routes.register);
              },
              child: const Text("Don't have an account? Create account"),
            )
          ],
        ),
      ),
    );
  }
}
