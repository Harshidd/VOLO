import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'design_system.dart';
import 'main.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final learnedWordsCount = ref.watch(learnedWordsCountProvider);
    final selectedLang = ref.watch(selectedLangProvider);

    String langDisplay = "İngilizce";
    if (selectedLang == "de") langDisplay = "Almanca";
    if (selectedLang == "nl") langDisplay = "Flemenkçe";

    return Scaffold(
      backgroundColor: VoloTheme.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildProfileHeader(),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  _buildStatCard("Öğrenilen Kelime", learnedWordsCount.toString(), Icons.book_rounded, Colors.blue),
                  const SizedBox(height: 16),
                  _buildStatCard("Doğruluk Oranı", "%92", Icons.analytics_rounded, Colors.green),
                  const SizedBox(height: 16),
                  _buildStatCard("Toplam Pratik", "42 Saat", Icons.timer_rounded, Colors.orange),
                  const SizedBox(height: 48),
                  _buildSectionTitle("Ayarlar"),
                  const SizedBox(height: 16),
                  _buildSettingsItem("Öğrenilecek Dil", langDisplay, Icons.language_rounded),
                  _buildSettingsItem("Persona", "Yazılımcı", Icons.person_search_rounded),
                  _buildSettingsItem("Hatırlatıcılar", "Açık (21:00)", Icons.notifications_active_rounded),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 80, bottom: 40, left: 24, right: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: VoloTheme.background,
            child: Icon(Icons.person_outline_rounded, size: 40, color: VoloTheme.primary),
          ),
          const SizedBox(height: 16),
          const Text("Kullanıcı", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const Text("Sokak Seviyesi: Pro", style: TextStyle(color: VoloTheme.primary, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: VoloTheme.subtleShadow,
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 14, color: Color(0xFF6B7280))),
              Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildSettingsItem(String label, String value, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: const Color(0xFF9CA3AF)),
          const SizedBox(width: 16),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          const Spacer(),
          Text(value, style: const TextStyle(color: VoloTheme.primary, fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          const Icon(Icons.chevron_right_rounded, size: 20, color: Color(0xFFD1D5DB)),
        ],
      ),
    );
  }
}
