import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';
import 'profile_screen.dart';
import 'history_screen.dart';
import 'achievements_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final UserService _userService = UserService();
  final AuthService _authService = AuthService();
  
  String _userName = '--';
  int _steps = 0;
  String _calories = '--';
  String _time = '--';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final data = await _userService.getUserData();
      final steps = data['actividad_resumen']?['pasosTotales'] ?? 0;
      
      if (mounted) {
        setState(() {
          _userName = data['datos_personales']?['nombre'] ?? 'Usuario';
          _steps = steps;
          _calories = (steps * 0.04).toStringAsFixed(0);
          _time = (steps / 100).toStringAsFixed(0);
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading dashboard: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  Widget _buildStatRow(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            text,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 15),
          Icon(icon, size: 40, color: color),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFFE8E5DD),
        toolbarHeight: 100,
        titleSpacing: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Image.asset(
                  'assets/img/logoTrazapie3.png',
                  width: 150, 
                ),
              Row(
                children: [
                   Text(
                    _userName,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(width: 10),
                  PopupMenuButton<String>(
                    child: CircleAvatar(
                      backgroundColor: Colors.transparent,
                      radius: 25,
                      child: Image.asset('assets/img/persona.png', errorBuilder: (_,__,___) => const Icon(Icons.person, color: AppColors.primary, size: 40)),
                    ),
                    onSelected: (value) {
                      if (value == 'logout') _logout();
                      if (value == 'profile') Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()));
                      if (value == 'home') _loadData();
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'home',
                        child: Text('Página de inicio'),
                      ),
                      const PopupMenuItem(
                        value: 'profile',
                        child: Text('Perfil'),
                      ),
                      const PopupMenuItem(
                        value: 'logout',
                        child: Text('Cerrar sesión'),
                      ),
                    ],
                  )
                ],
              )
            ],
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Placeholder Map
                  Container(
                    height: 250,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(15),
                      image: const DecorationImage(
                        image: AssetImage('assets/img/mapa.png'), // Need to verify if this exists or just fallback
                        fit: BoxFit.cover,
                      )
                    ),
                    child: const Center(child: Text("Mapa", style: TextStyle(color: Colors.grey))),
                  ),
                  const SizedBox(height: 30),
                  
                  // Stats
                  _buildStatRow(Icons.directions_walk, 'Pasos: $_steps', Colors.black),
                  _buildStatRow(Icons.favorite, 'Calorías: $_calories', Colors.red),
                  _buildStatRow(Icons.access_time_filled, 'Tiempo de actividad: $_time min', Colors.black),
                  
                  const SizedBox(height: 40),
                  
                  // Navigation Images
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const AchievementsScreen()));
                    },
                    child: Image.asset('assets/img/logros.png', height: 100),
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const HistoryScreen()));
                    },
                    child: Image.asset('assets/img/historial.png', height: 100),
                  ),
                ],
              ),
            ),
    );
  }
}
