import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../widgets/custom_text_field.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nombreController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _edadController = TextEditingController();
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();
  
  bool _isLoading = false;
  String _message = '';
  bool _isSuccess = false;

  @override
  void dispose() {
    _nombreController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _edadController.dispose();
    _pesoController.dispose();
    _alturaController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    // Basic validation
    if (_nombreController.text.isEmpty || 
        _emailController.text.isEmpty || 
        _passwordController.text.isEmpty) {
      setState(() {
        _message = 'Por favor, completa los campos principales.';
        _isSuccess = false;
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _message = '';
    });

    try {
      // Simulation of registration as seen in registro.js
      await Future.delayed(const Duration(milliseconds: 1500));
      
      if (mounted) {
        setState(() {
          _message = '¡Registro completado! Redirigiendo...';
          _isSuccess = true;
          _isLoading = false;
        });

        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _message = 'Error en el registro: $e';
          _isSuccess = false;
          _isLoading = false;
        });
      }
    }
  }

  Widget _buildFieldRow(String label, TextEditingController controller, {bool isNumber = false, bool isPassword = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 20,
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
          CustomTextField(
            controller: controller,
            hintText: 'Tu $label',
            obscureText: isPassword,
            keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          children: [
            const SizedBox(height: 40),
            Image.asset(
              'assets/img/logoTrazapie3.png',
              width: 200,
            ),
            const SizedBox(height: 30),
            _buildFieldRow('Nombre', _nombreController),
            _buildFieldRow('Email', _emailController),
            _buildFieldRow('Contraseña', _passwordController, isPassword: true),
            _buildFieldRow('Edad', _edadController, isNumber: true),
            _buildFieldRow('Peso (kg)', _pesoController, isNumber: true),
            _buildFieldRow('Altura (cm)', _alturaController, isNumber: true),
            const SizedBox(height: 30),
            if (_isLoading)
              const CircularProgressIndicator()
            else
              ElevatedButton(
                onPressed: _handleRegister,
                child: const SizedBox(
                  width: 200,
                  child: Center(child: Text('Confirmar Registro')),
                ),
              ),
            if (_message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 15),
                child: Text(
                  _message,
                  style: TextStyle(
                    color: _isSuccess ? AppColors.primary : AppColors.error,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('¿Ya tienes cuenta? Entra aquí'),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
