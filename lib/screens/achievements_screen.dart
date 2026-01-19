import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';

class AchievementsScreen extends StatefulWidget {
  const AchievementsScreen({super.key});

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {
  final UserService _userService = UserService();
  String _userName = '--';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    try {
      final data = await _userService.getUserData();
      if (mounted) {
        setState(() {
          _userName = data['datos_personales']?['nombre'] ?? '--';
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Widget _buildAchievement(String asset, String title, {bool isLocked = false}) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
             ClipRRect(
               borderRadius: BorderRadius.circular(15),
               child: ColorFiltered(
                 colorFilter: isLocked 
                    ? const ColorFilter.mode(Colors.grey, BlendMode.saturation)
                    : const ColorFilter.mode(Colors.transparent, BlendMode.multiply),
                 child: Image.asset(asset, width: 150),
               ),
             ),
             if (isLocked)
               Image.asset('assets/img/candado.png', width: 60),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ],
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
             Text(_userName, style: const TextStyle(color: AppColors.primary)),
          ],
        ),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Wrap(
                  spacing: 20,
                  runSpacing: 30,
                  alignment: WrapAlignment.center,
                  children: [
                    _buildAchievement('assets/img/20kPasos.png', 'Hitos de pasos:\n20.000 pasos'),
                    _buildAchievement('assets/img/3dias.png', 'Días de objetivos cumplidos:\n3 días'),
                    _buildAchievement('assets/img/racha5dias.png', 'Racha de días seguidos:\n5 días'),
                    _buildAchievement('assets/img/100kPasos.png', 'Logro oculto\nPor descubrir', isLocked: true),
                    _buildAchievement('assets/img/logroFinal.png', 'Logro oculto\nPor descubrir', isLocked: true),
                  ],
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
    );
  }
}
