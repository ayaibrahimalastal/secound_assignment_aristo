import 'package:flutter/material.dart';

class CityColor {
  final String city;
  final Color color;
  const CityColor({required this.city, required this.color});
}

class ColorMatchingScreen extends StatefulWidget {
  const ColorMatchingScreen({super.key});

  @override
  State<ColorMatchingScreen> createState() => _ColorMatchingScreenState();
}

class _ColorMatchingScreenState extends State<ColorMatchingScreen> {
  // 1. ترجمة أسماء المدن إلى الإنجليزية
  final List<CityColor> cities = const [
    CityColor(city: 'Gaza', color: Colors.red),
    CityColor(city: 'Jerusalem', color: Colors.green),
    CityColor(city: 'Haifa', color: Colors.blue),
  ];

  // key = color value, value = whether matched
  late Map<int, bool> matched;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  void _resetGame() {
    setState(() {
      matched = {for (var c in cities) c.color.value: false};
    });
  }

  bool get _allMatched => matched.values.every((v) => v);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Match Cities & Colors'), // ترجمة العنوان
        backgroundColor: Colors.black87,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          const SizedBox(height: 24),
          if (_allMatched) _buildWinBanner(),
          // ترجمة النص الإرشادي وإزالة الـ RTL
          const Text(
            'Drag each city to its matching color target',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 32),
          // Draggable circles
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: cities.map((city) => _buildDraggable(city)).toList(),
          ),
          const SizedBox(height: 48),
          // Drop targets
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: cities.map((city) => _buildDropTarget(city)).toList(),
          ),
          const SizedBox(height: 32),
          // ترجمة زر إعادة اللعبة
          ElevatedButton.icon(
            onPressed: _resetGame,
            icon: const Icon(Icons.refresh),
            label: const Text('Reset Game'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black87, 
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDraggable(CityColor city) {
    final isMatched = matched[city.color.value] ?? false;
    if (isMatched) {
      return SizedBox(
        width: 80,
        height: 80,
        child: Opacity(opacity: 0.3, child: _colorCircle(city)),
      );
    }
    return Draggable<CityColor>(
      data: city,
      feedback: Material(
        color: Colors.transparent,
        child: Opacity(opacity: 0.85, child: _colorCircle(city)),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: _colorCircle(city)),
      child: _colorCircle(city),
    );
  }

  Widget _colorCircle(CityColor city) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: city.color,
        boxShadow: [
          BoxShadow(
            color: city.color.withOpacity(0.4), 
            blurRadius: 8, 
            spreadRadius: 2,
          )
        ],
      ),
      alignment: Alignment.center,
      child: Text(
        city.city,
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
        // تم إزالة textDirection: TextDirection.rtl ليتناسب مع الإنجليزية
      ),
    );
  }

  Widget _buildDropTarget(CityColor city) {
    final isMatched = matched[city.color.value] ?? false;
    return DragTarget<CityColor>(
      onWillAcceptWithDetails: (details) => details.data.color.value == city.color.value,
      onAcceptWithDetails: (details) {
        setState(() => matched[city.color.value] = true);
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;
        final isRejecting = rejectedData.isNotEmpty;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isMatched
                ? city.color
                : isHovering
                    ? city.color.withOpacity(0.3)
                    : isRejecting
                        ? Colors.red.withOpacity(0.2)
                        : Colors.grey[200],
            border: Border.all(
              color: isRejecting ? Colors.red : city.color,
              width: 3,
            ),
          ),
          alignment: Alignment.center,
          child: isMatched
              ? const Icon(Icons.check, color: Colors.white, size: 36)
              : isRejecting
                  ? const Icon(Icons.close, color: Colors.red)
                  : null,
        );
      },
    );
  }

  Widget _buildWinBanner() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.green[700],
        borderRadius: BorderRadius.circular(12),
      ),
      // ترجمة نص الفوز وإزالة الـ RTL
      child: const Text(
        '🎉 Well done! All cities matched!',
        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}