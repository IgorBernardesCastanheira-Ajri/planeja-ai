import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../utils/firebase_errors.dart';
import '../widgets/app_feedback.dart';
import '../widgets/planeja_button.dart';
import '../widgets/planeja_scaffold.dart';
import '../widgets/planeja_text_field.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    if (_isLoading) return;

    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (password != confirmPassword) {
      showAppSnackBar(context, 'As senhas não coincidem.');
      return;
    }

    setState(() => _isLoading = true);
    try {
      await AuthService.instance.signUp(
        email: _emailController.text,
        password: password,
      );
      if (mounted) {
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (error) {
      if (mounted) {
        showAppSnackBar(context, firebaseErrorMessage(error));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PlanejaScaffold(
      showBackButton: true,
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              28,
              24,
              28,
              40 + MediaQuery.viewInsetsOf(context).bottom,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                children: [
                  const PlanejaHeader(),
                  const SizedBox(height: 48),
                  PlanejaTextField(
                    label: 'Email',
                    controller: _emailController,
                    hintText: 'seu@email.com',
                  ),
                  const SizedBox(height: 20),
                  PlanejaTextField(
                    label: 'Senha',
                    controller: _passwordController,
                    obscureText: true,
                    hintText: '••••••••',
                  ),
                  const SizedBox(height: 20),
                  PlanejaTextField(
                    label: 'Confirmar senha',
                    controller: _confirmPasswordController,
                    obscureText: true,
                    hintText: '••••••••',
                    onSubmitted: (_) => _register(),
                  ),
                  const SizedBox(height: 48),
                  PlanejaButton(
                    label: _isLoading ? 'Cadastrando...' : 'Cadastrar',
                    onPressed: _isLoading ? null : _register,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
