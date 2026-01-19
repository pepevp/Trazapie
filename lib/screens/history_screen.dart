import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final UserService _userService = UserService();
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  Map<String, dynamic>? _userData;
  bool _isLoading = true;

  Map<String, dynamic>? _selectedDayData;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      final data = await _userService.getUserData();
      if (mounted) {
        setState(() {
          _userData = data;
          _isLoading = false;
          _updateSelectedDayData();
        });
      }
    } catch (e) {
      debugPrint('Error loading history: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _updateSelectedDayData() {
    if (_userData == null || _selectedDay == null) return;
    
    final history = _userData!['historial_actividad'] as List<dynamic>? ?? [];
    final dateString = DateFormat('yyyy-MM-dd').format(_selectedDay!);
    
    try {
      _selectedDayData = history.firstWhere(
        (element) => element['fecha'] == dateString,
        orElse: () => null,
      );
    } catch (_) {
      _selectedDayData = null;
    }
  }

  bool _hasDataForDay(DateTime day) {
    if (_userData == null) return false;
    final history = _userData!['historial_actividad'] as List<dynamic>? ?? [];
    final dateString = DateFormat('yyyy-MM-dd').format(day);
    return history.any((element) => element['fecha'] == dateString);
  }

  Widget _buildCalendarDay(DateTime day) {
    bool isSelected = _selectedDay != null && 
        day.year == _selectedDay!.year && 
        day.month == _selectedDay!.month && 
        day.day == _selectedDay!.day;
    
    bool hasData = _hasDataForDay(day);
    bool isToday = day.year == DateTime.now().year && 
                  day.month == DateTime.now().month && 
                  day.day == DateTime.now().day;
    bool isFuture = day.isAfter(DateTime.now());

    return GestureDetector(
      onTap: isFuture ? null : () {
        setState(() {
          _selectedDay = day;
          _updateSelectedDayData();
        });
      },
      child: Container(
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isSelected 
              ? AppColors.primary 
              : (hasData ? AppColors.primary.withOpacity(0.1) : Colors.transparent),
          border: hasData ? Border.all(color: AppColors.primary, width: 2) : null,
          boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))] : null,
        ),
        child: Center(
          child: Text(
            day.day.toString(),
            style: TextStyle(
              color: isSelected ? Colors.white : (isFuture ? Colors.grey[300] : (hasData ? AppColors.primary : Colors.black)),
              fontWeight: isSelected || hasData ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final firstDayOfMonth = DateTime(_focusedDay.year, _focusedDay.month, 1);
    final daysInMonth = DateTime(_focusedDay.year, _focusedDay.month + 1, 0).day;
    final startingWeekday = firstDayOfMonth.weekday; // 1 = Mon, 7 = Sun

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFE8E5DD),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
             Image.asset('assets/img/logoTrazapie3.png', width: 120),
             Text(_userData?['datos_personales']?['nombre'] ?? '--', style: const TextStyle(color: AppColors.primary)),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Calendar Card
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 20),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 30, offset: const Offset(0, 10))],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.chevron_left),
                              onPressed: () => setState(() => _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1)),
                            ),
                            Text(
                              DateFormat('MMMM yyyy', 'es').format(_focusedDay).toUpperCase(),
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primary),
                            ),
                            IconButton(
                              icon: const Icon(Icons.chevron_right),
                              onPressed: () => setState(() => _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        // Weekday labels
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: ['L', 'M', 'X', 'J', 'V', 'S', 'D'].map((d) => Text(d, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey))).toList(),
                        ),
                        const SizedBox(height: 10),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7),
                          itemCount: 42, // Fix size for grid
                          itemBuilder: (context, index) {
                            int dayOffset = index - (startingWeekday - 1);
                            if (dayOffset < 0 || dayOffset >= daysInMonth) return const SizedBox();
                            
                            DateTime day = DateTime(_focusedDay.year, _focusedDay.month, dayOffset + 1);
                            return _buildCalendarDay(day);
                          },
                        ),
                      ],
                    ),
                  ),
                  
                  // Day Info
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(color: const Color(0xFFFDFDFD), borderRadius: BorderRadius.circular(15)),
                    child: Column(
                      children: [
                        _buildDataRow('Pasos', '${_selectedDayData?['pasos'] ?? 0}', 'assets/img/pies.png'),
                        _buildDataRow('Calorías', '${_selectedDayData?['calorias'] ?? 0}', 'assets/img/corazon.png'),
                        _buildDataRow('Tiempo', '${_selectedDayData?['tiempo_minutos'] ?? 0} min', 'assets/img/reloj.png'),
                      ],
                    ),
                  )
                ],
              ),
            ),
    );
  }

  Widget _buildDataRow(String label, String value, String asset) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 5)],
      ),
      child: Row(
        children: [
          Text(label, style: const TextStyle(fontSize: 20, color: AppColors.primary, fontWeight: FontWeight.bold)),
          const Spacer(),
          Text(value, style: const TextStyle(fontSize: 22, color: Colors.black)),
          const SizedBox(width: 15),
          Image.asset(asset, width: 35, height: 35),
        ],
      ),
    );
  }
}
