import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_text_field.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final UserService _userService = UserService();
  
  final _nombreController = TextEditingController();
  final _apellidosController = TextEditingController();
  final _emailController = TextEditingController();
  final _edadController = TextEditingController();
  final _pesoController = TextEditingController();
  final _alturaController = TextEditingController();
  final _objetivoController = TextEditingController();
  
  bool _isLoading = true;
  String _userName = '--';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    try {
      final data = await _userService.getUserData();
      final per = data['datos_personales'] ?? {};
      final fisico = per['perfil_fisico'] ?? {};
      final actividad = data['actividad_resumen'] ?? {};

      if (mounted) {
        setState(() {
          _userName = per['nombre'] ?? '';
          _nombreController.text = per['nombre'] ?? '';
          _apellidosController.text = per['apellidos'] ?? '';
          _emailController.text = per['email'] ?? '';
          _edadController.text = fisico['edad']?.toString() ?? '';
          _pesoController.text = fisico['peso']?.toString() ?? '';
          _alturaController.text = fisico['altura']?.toString() ?? '';
          _objetivoController.text = actividad['objetivoPasos']?.toString() ?? '';
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading profile: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _saveChanges() async {
    setState(() => _isLoading = true);
    
    final data = {
      "datos_personales.nombre": _nombreController.text,
      "datos_personales.apellidos": _apellidosController.text,
      "datos_personales.perfil_fisico.edad": int.tryParse(_edadController.text),
      "datos_personales.perfil_fisico.peso": double.tryParse(_pesoController.text),
      "datos_personales.perfil_fisico.altura": double.tryParse(_alturaController.text),
      "actividad_resumen.objetivoPasos": int.tryParse(_objetivoController.text),
    };

    final success = await _userService.updateProfile(data);
    
    if (mounted) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? 'Perfil actualizado' : 'Error al actualizar'),
          backgroundColor: success ? AppColors.primary : AppColors.error,
        ),
      );
      if (success) _loadProfile();
    }
  }

  Widget _buildInfoRow(String label, TextEditingController controller, {bool isNumber = false, bool readOnly = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          TextField(
            controller: controller,
            readOnly: readOnly,
            keyboardType: isNumber ? TextInputType.number : TextInputType.text,
            style: const TextStyle(fontSize: 18),
            decoration: const InputDecoration(
              fillColor: Colors.transparent,
              border: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8E5DD),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Image.asset('assets/img/logoTrazapie3.png', width: 120),
             Text(_userName, style: const TextStyle(color: AppColors.primary, fontSize: 18)),
          ],
        ),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Photo
                    Expanded(
                      flex: 1,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Image.asset('assets/img/Foto.png', fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(width: 20),
                    // Form fields
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          _buildInfoRow('Nombre', _nombreController),
                          _buildInfoRow('Apellidos', _apellidosController),
                          _buildInfoRow('Correo', _emailController, readOnly: true),
                          _buildInfoRow('Edad', _edadController, isNumber: true),
                          _buildInfoRow('Peso', _pesoController, isNumber: true),
                          _buildInfoRow('Altura', _alturaController, isNumber: true),
                          _buildInfoRow('Objetivo diario', _objetivoController, isNumber: true),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: _saveChanges,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text('Guardar Cambios'),
                ),
              ],
            ),
          ),
    );
  }
}
