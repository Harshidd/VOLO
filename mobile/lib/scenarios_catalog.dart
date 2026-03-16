import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'design_system.dart';
import 'main.dart';

class ScenariosCatalogScreen extends ConsumerStatefulWidget {
  const ScenariosCatalogScreen({super.key});

  @override
  ConsumerState<ScenariosCatalogScreen> createState() => _ScenariosCatalogScreenState();
}

class _ScenariosCatalogScreenState extends ConsumerState<ScenariosCatalogScreen> {
  Map<String, dynamic> _missions = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMissions();
  }

  Future<void> _loadMissions() async {
    final String response = await rootBundle.loadString('assets/data/missions_db.json');
    final data = await json.decode(response);
    final lang = ref.read(selectedLangProvider);
    setState(() {
      _missions = data[lang];
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoloTheme.background,
      appBar: AppBar(
        backgroundColor: VoloTheme.background,
        elevation: 0,
        title: const Text("SCENARIO CATALOG", style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: VoloTheme.textDark)),
        leading: IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.arrow_back_ios_new_rounded, color: VoloTheme.textDark)),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            padding: const EdgeInsets.all(24),
            itemCount: _missions.length,
            itemBuilder: (context, index) {
              final key = _missions.keys.elementAt(index);
              final mission = _missions[key];
              return _buildMissionCard(key, mission);
            },
          ),
    );
  }

  Widget _buildMissionCard(String id, dynamic mission) {
    return GestureDetector(
      onTap: () {
        ref.read(activeScenarioProvider.notifier).state = id;
        Navigator.pushNamed(context, '/practice_intro');
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.grey.withOpacity(0.05)),
          boxShadow: VoloTheme.softShadow,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: VoloTheme.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
              child: Icon(_getIcon(id), color: VoloTheme.primary),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(mission['title'], style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: VoloTheme.textDark)),
                   Text("${(mission['steps'] as List).length} STEPS • SURVIVAL A2", style: const TextStyle(fontSize: 10, fontWeight: FontWeight.black, color: Colors.grey, letterSpacing: 0.5)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_rounded, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }

  IconData _getIcon(String id) {
    switch(id) {
      case 'market': return Icons.shopping_basket_rounded;
      case 'taxi': return Icons.local_taxi_rounded;
      case 'doctor': return Icons.medical_services_rounded;
      case 'restaurant': return Icons.restaurant_rounded;
      case 'hotel': return Icons.hotel_rounded;
      case 'bureaucracy': return Icons.landmark_rounded;
      default: return Icons.explore_rounded;
    }
  }
}
