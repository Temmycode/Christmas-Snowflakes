import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
      ),
      home: const SnowFlakeScreen(),
    );
  }
}

class SnowFlake {
  Offset position;
  double speed;
  double radius;

  SnowFlake(this.position, this.speed, this.radius);
}

class SnowPainter extends CustomPainter {
  final List<SnowFlake> flakes;

  SnowPainter(this.flakes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white30;

    for (final flake in flakes) {
      canvas.drawCircle(flake.position, flake.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class SnowFlakeScreen extends StatefulWidget {
  const SnowFlakeScreen({super.key});
  @override
  State<SnowFlakeScreen> createState() => _SnowFlakeScreenState();
}

class _SnowFlakeScreenState extends State<SnowFlakeScreen>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final List<SnowFlake> flakes = [];

  @override
  void initState() {
    super.initState();

    // create flakes
    for (int i = 0; i < 100; i++) {
      flakes.add(
        SnowFlake(
          Offset(Random().nextDouble() * 400, Random().nextDouble() * 800),
          1 + Random().nextDouble() * 3,
          1 + Random().nextDouble() * 2,
        ),
      );
    }

    _ticker = createTicker((_) {
      setState(() {
        for (final flake in flakes) {
          flake.position = Offset(
            flake.position.dx,
            flake.position.dy + flake.speed,
          );

          if (flake.position.dy > 800) {
            flake.position = Offset(Random().nextDouble() * 400, 0);
          }
        }
      });
    })..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: SnowPainter(flakes), size: Size.infinite);
  }
}
