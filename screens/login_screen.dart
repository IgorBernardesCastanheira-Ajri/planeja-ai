import 'package:flutter/material.dart';

import '../utils/firebase_errors.dart';
import '../widgets/app_feedback.dart';
import '../widgets/planeja_button.dart';
import '../widgets/planeja_scaffold.dart';
import '../widgets/planeja_text_field.dart';
import '../services/auth_service.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _goToRegister() {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) {
          return const RegisterScreen();
        },
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  Future<void> _signIn() async {
    if (_isLoading) return;

    setState(() => _isLoading = true);
    try {
      await AuthService.instance.signIn(
        email: _emailController.text,
        password: _passwordController.text,
      );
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
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  28,
                  48,
                  28,
                  32 + MediaQuery.viewInsetsOf(context).bottom,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight - 80),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const PlanejaHeader(welcomeText: 'Bem vindo, usuário!'),
                      const SizedBox(height: 64),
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
                        onSubmitted: (_) => _signIn(),
                      ),
                      const SizedBox(height: 32),
                      PlanejaButton(
                        label: _isLoading ? 'Entrando...' : 'Entrar',
                        onPressed: _isLoading ? null : _signIn,
                      ),
                      const SizedBox(height: 48),
                      PlanejaTextLink(
                        prefix: 'Não é cadastrado?',
                        linkText: 'Cadastre-se',
                        onTap: _isLoading ? () {} : _goToRegister,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
