import 'package:flutter/material.dart';
import 'task_manager_screen.dart';
import 'color_matching_screen.dart';
import 'loading_dots_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gaza Flutter Mentorship — Week 2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Week 2 — Challenges'), // تحويل عنوان الـ AppBar للإنجليزية
        backgroundColor: Colors.green[800],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ChallengeButton(
              label: '📋 Challenge 1 — Task Manager', // تحويل النص للإنجليزية
              color: Colors.green[700]!,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const TaskManagerScreen())),
            ),
            const SizedBox(height: 16),
            _ChallengeButton(
              label: '🎨 Challenge 2 — Color Matching', // تحويل النص للإنجليزية
              color: Colors.black87,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ColorMatchingScreen())),
            ),
            const SizedBox(height: 16),
            _ChallengeButton(
              label: '✨ Challenge 3 — Loading Dots', // تحويل النص للإنجليزية
              color: Colors.red[700]!,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const LoadingDotsScreen())),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChallengeButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ChallengeButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 18),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      // تم إزالة textDirection: TextDirection.rtl ليعود النص للاتجاه الطبيعي (اليسار) تماشياً مع الإنجليزية
      child: Text(label), 
    );
  }
}