import 'package:flutter/material.dart';
import '../../widgets/auth_text_field.dart';
import '../../widgets/primary_button.dart';
import '../home/home_screen.dart';

class SignupScreen extends StatefulWidget {
  static const routeName = '/signup';

  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitSignup() {
    if (_formKey.currentState?.validate() != true) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Signup')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            shrinkWrap: true,
            children: [
              const SizedBox(height: 24),
              const Text(
                'إنشاء حساب جديد',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              AuthTextField(
                controller: _nameController,
                labelText: 'Name',
                hintText: 'ادخل الاسم كامل',
                validator: (value) {
                  return (value == null || value.isEmpty)
                      ? 'الاسم مطلوب'
                      : null;
                },
              ),
              const SizedBox(height: 16),
              AuthTextField(
                controller: _usernameController,
                labelText: 'Username',
                hintText: 'اختر اسم مستخدم',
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
                hintText: 'اختر كلمة المرور',
                obscureText: true,
                validator: (value) {
                  return (value == null || value.isEmpty)
                      ? 'كلمة المرور مطلوبة'
                      : null;
                },
              ),
              const SizedBox(height: 24),
              PrimaryButton(text: 'Signup', onPressed: _submitSignup),
            ],
          ),
        ),
      ),
    );
  }
}
