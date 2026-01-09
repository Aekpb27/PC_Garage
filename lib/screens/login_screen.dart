import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:animate_do/animate_do.dart';

import '../controllers/auth_controller.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/gradient_button.dart';
import '../widgets/custom_alert_dialog.dart';
import '../widgets/animated_background.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _rememberMe = false;

  late AnimationController _shakeController;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthController>();

    return Scaffold(
      body: AnimatedBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FadeInDown(
                      duration: const Duration(milliseconds: 800),
                      child: Pulse(
                        infinite: true,
                        duration: const Duration(seconds: 2),
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 20,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.computer,
                            size: 60,
                            color: Color(0xFFAB47BC),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    FadeInDown(
                      delay: const Duration(milliseconds: 200),
                      child: const Text(
                        'Welcome Back',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF4A148C),
                          letterSpacing: -1,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    FadeInDown(
                      delay: const Duration(milliseconds: 300),
                      child: Text(
                        'Sign in to access your account',
                        style: TextStyle(
                          fontSize: 16,
                          color: const Color(0xFF7B1FA2).withOpacity(0.7),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ปุ่มทดสอบ API
                    FadeInUp(
                      delay: const Duration(milliseconds: 350),
                      child: TextButton.icon(
                        onPressed: () async {
                          final auth = context.read<AuthController>();
                          final connected = await auth.testConnection();

                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  connected
                                      ? '✅ API Connected Successfully!'
                                      : '❌ API Connection Failed - Check Console Log',
                                ),
                                backgroundColor: connected ? Colors.green : Colors.red,
                                duration: const Duration(seconds: 3),
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.wifi_tethering, color: Color(0xFFAB47BC)),
                        label: const Text(
                          'Test API Connection',
                          style: TextStyle(color: Color(0xFFAB47BC)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    FadeInUp(
                      delay: const Duration(milliseconds: 400),
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.95),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 30,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            SlideInLeft(
                              delay: const Duration(milliseconds: 500),
                              child: CustomTextField(
                                controller: _emailCtrl,
                                label: 'Email',
                                hint: 'Enter your email',
                                prefixIcon: Icons.email_outlined,
                                keyboardType: TextInputType.emailAddress,
                                validator: (v) {
                                  if (v == null || v.trim().isEmpty) {
                                    return 'Email required';
                                  }
                                  if (!v.contains('@')) return 'Invalid email';
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(height: 16),
                            SlideInRight(
                              delay: const Duration(milliseconds: 600),
                              child: CustomTextField(
                                controller: _passCtrl,
                                label: 'Password',
                                hint: 'Enter your password',
                                prefixIcon: Icons.lock_outline,
                                obscureText: _obscure,
                                validator: (v) {
                                  if (v == null || v.isEmpty) {
                                    return 'Password required';
                                  }
                                  if (v.length < 6) return 'Min 6 characters';
                                  return null;
                                },
                                suffixIcon: IconButton(
                                  onPressed: () => setState(() => _obscure = !_obscure),
                                  icon: Icon(
                                    _obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            FadeIn(
                              delay: const Duration(milliseconds: 700),
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: _rememberMe,
                                    onChanged: (v) => setState(() => _rememberMe = v ?? false),
                                    activeColor: const Color(0xFFBA68C8),
                                  ),
                                  const Text('Remember me'),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('Forgot password feature coming soon'),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      'Forgot?',
                                      style: TextStyle(color: Color(0xFFAB47BC)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
                            FadeInUp(
                              delay: const Duration(milliseconds: 800),
                              child: GradientButton(
                                onPressed: () => _handleLogin(context),
                                loading: auth.loading,
                                child: const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.login, color: Colors.white),
                                    SizedBox(width: 8),
                                    Text(
                                      'Sign In',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    FadeInUp(
                      delay: const Duration(milliseconds: 900),
                      child: Column(
                        children: [
                          Text(
                            'Or continue with',
                            style: TextStyle(
                              color: const Color(0xFF7B1FA2).withOpacity(0.6),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _socialButton(Icons.g_mobiledata, 'Google'),
                              const SizedBox(width: 16),
                              _socialButton(Icons.facebook, 'Facebook'),
                              const SizedBox(width: 16),
                              _socialButton(Icons.apple, 'Apple'),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    FadeInUp(
                      delay: const Duration(milliseconds: 1000),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Don\'t have an account? ',
                            style: TextStyle(
                              color: const Color(0xFF7B1FA2).withOpacity(0.7),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              // TODO: Navigate to register
                            },
                            child: const Text(
                              'Sign Up',
                              style: TextStyle(
                                color: Color(0xFF4A148C),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialButton(IconData icon, String label) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$label login coming soon')),
        );
      },
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF).withOpacity(0.7),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFBA68C8).withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Icon(icon, color: const Color(0xFFAB47BC), size: 30),
      ),
    );
  }

  Future<void> _handleLogin(BuildContext context) async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      _shakeController.forward().then((_) => _shakeController.reverse());
      return;
    }

    final auth = context.read<AuthController>();
    final success = await auth.login(_emailCtrl.text.trim(), _passCtrl.text);

    if (!mounted) return;

    if (success) {
      await CustomAlertDialog.show(
        context: context,
        isSuccess: true,
        title: 'Login Successful!',
        message: 'Welcome back, ${auth.user?.name ?? "User"}',
        autoClose: true,
        duration: const Duration(milliseconds: 1500),
      );

      if (!mounted) return;

      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const HomeScreen(),
          transitionDuration: const Duration(milliseconds: 500),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(
              opacity: animation,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.8, end: 1.0).animate(
                  CurvedAnimation(parent: animation, curve: Curves.easeOut),
                ),
                child: child,
              ),
            );
          },
        ),
      );
    } else {
      await CustomAlertDialog.show(
        context: context,
        isSuccess: false,
        title: 'Login Failed',
        message: auth.error ?? 'Invalid email or password',
        autoClose: false,
      );
    }
  }
}
