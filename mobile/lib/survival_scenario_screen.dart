import 'package:flutter/material.dart';
import 'design_system.dart';

class SurvivalScenarioScreen extends StatefulWidget {
  final SurvivalScenario scenario;
  const SurvivalScenarioScreen({super.key, required this.scenario});

  @override
  State<SurvivalScenarioScreen> createState() => _SurvivalScenarioScreenState();
}

class _SurvivalScenarioScreenState extends State<SurvivalScenarioScreen> {
  int _activeStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoloTheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: VoloTheme.primary),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            _buildHeader(),
            const SizedBox(height: 48),
            Expanded(
              child: ListView.builder(
                itemCount: _activeStep + 1,
                itemBuilder: (context, index) {
                  final step = widget.scenario.steps[index];
                  return _buildChatBubble(step, index == _activeStep);
                },
              ),
            ),
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: VoloTheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            widget.scenario.category.toUpperCase(),
            style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: VoloTheme.primary),
          ),
        ),
        const SizedBox(height: 12),
        Text(widget.scenario.title, style: VoloTheme.meditative.textTheme.displayLarge),
      ],
    );
  }

  Widget _buildChatBubble(SurvivalStep step, bool isActive) {
    bool isUser = step.speaker == 'User';
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 500),
      opacity: 1.0,
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isUser ? Colors.white : VoloTheme.background,
          borderRadius: BorderRadius.circular(24),
          border: isUser ? Border.all(color: VoloTheme.tertiary) : null,
          boxShadow: isUser ? VoloTheme.softShadow : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(step.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: VoloTheme.primary)),
            const SizedBox(height: 8),
            Text(step.translation, style: const TextStyle(fontSize: 14, color: Color(0xFF6B7280))),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    bool isLast = _activeStep == widget.scenario.steps.length - 1;
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: ElevatedButton(
        onPressed: () {
          if (!isLast) {
            setState(() => _activeStep++);
          } else {
            Navigator.pop(context);
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: VoloTheme.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 64),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          elevation: 0,
        ),
        child: Text(isLast ? "SENARYOYU BİTİR" : "SIRADAKİ ADIM", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
