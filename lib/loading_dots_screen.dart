import 'package:flutter/material.dart';

class LoadingDotsScreen extends StatefulWidget {
  const LoadingDotsScreen({super.key});

  @override
  State<LoadingDotsScreen> createState() => _LoadingDotsScreenState();
}

class _LoadingDotsScreenState extends State<LoadingDotsScreen>
    with TickerProviderStateMixin {
  // Palestinian flag colors: black, green, red
  static const List<Color> dotColors = [
    Colors.black,
    Color(0xFF009736), // green
    Color(0xFFCE1126), // red
  ];

  static const List<Duration> delays = [
    Duration(milliseconds: 0),
    Duration(milliseconds: 250),
    Duration(milliseconds: 500),
  ];

  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _scaleAnims;
  late final List<Animation<double>> _opacityAnims;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(
      3,
      (i) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 600),
      ),
    );

    _scaleAnims = _controllers.map((c) {
      return Tween<double>(begin: 0.4, end: 1.2).animate(
        CurvedAnimation(parent: c, curve: Curves.easeInOut),
      );
    }).toList();

    _opacityAnims = _controllers.map((c) {
      return Tween<double>(begin: 0.2, end: 1.0).animate(
        CurvedAnimation(parent: c, curve: Curves.easeInOut),
      );
    }).toList();

    _startSequence();
  }

  void _startSequence() {
    for (int i = 0; i < 3; i++) {
      Future.delayed(delays[i], () {
        if (!mounted) return;
        _controllers[i].repeat(reverse: true);
      });
    }
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Loading Screen'), // 1. ترجمة عنوان الـ AppBar
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 2. ترجمة نص حالة التحميل وإزالة الـ textDirection
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Loading aid distribution data...',
                style: TextStyle(fontSize: 16, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (i) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: AnimatedBuilder(
                    animation: _controllers[i],
                    builder: (context, child) {
                      return Opacity(
                        opacity: _opacityAnims[i].value,
                        child: Transform.scale(
                          scale: _scaleAnims[i].value,
                          child: Container(
                            width: 20,
                            height: 20,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: dotColors[i],
                              boxShadow: [
                                BoxShadow(
                                  color: dotColors[i].withOpacity(0.4),
                                  blurRadius: 6,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}