import 'package:flutter/material.dart';
import 'package:train_api/repos/auth_repo.dart';
import 'package:train_api/screens/home/home_screen.dart';
import 'package:train_api/services/auth_api_service.dart';
import '../../widgets/auth_text_field.dart';
import '../../widgets/primary_button.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final AuthRepo authRepo = AuthRepo(AuthApiService());
  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitLogin() async {
    if (_formKey.currentState?.validate() != true) return;

    try {
      await authRepo.login(
        username: _usernameController.text.trim(),
        password: _passwordController.text,
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'تسجيل دخول',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),
              AuthTextField(
                controller: _usernameController,
                labelText: 'Username',
                hintText: 'ادخل اسم المستخدم',
                validator: (value) {
                  return (value == null || value.isEmpty)
                      ? 'اسم المستخدم مطلوب'
                      : null;
                },
              ),
              const SizedBox(height: 16),
              AuthTextField(
                controller: _passwordController,
                labelText: 'Password',
                hintText: 'ادخل كلمة المرور',
                obscureText: true,
                validator: (value) {
                  return (value == null || value.isEmpty)
                      ? 'كلمة المرور مطلوبة'
                      : null;
                },
              ),
              const SizedBox(height: 24),
              PrimaryButton(text: 'Login', onPressed: _submitLogin),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('ليس لديك حساب؟'),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupScreen(),
                        ),
                      );
                    },
                    child: const Text('Signup'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
