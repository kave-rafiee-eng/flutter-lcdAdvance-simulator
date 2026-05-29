import 'package:flutter/material.dart';
import 'package:lcd_sim/GridPainter.dart';
import 'package:lcd_sim/lcdBuffer.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const BoolGridDemoPage(),
      theme: ThemeData(useMaterial3: true),
    );
  }
}

class BoolGridDemoPage extends StatefulWidget {
  const BoolGridDemoPage({super.key});

  @override
  State<BoolGridDemoPage> createState() => _BoolGridDemoPageState();
}

class _BoolGridDemoPageState extends State<BoolGridDemoPage> {
  static const double cellSize = 5;

  late Lcdbuffer _lcdbuffer;

  @override
  void initState() {
    super.initState();

    _lcdbuffer = Lcdbuffer(96, 128);

    for (int i = 0; i < 16; i++) {
      _lcdbuffer.set(i, i, true);
      _lcdbuffer.set(i, 15 - i, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = _lcdbuffer.cols * cellSize;
    final h = _lcdbuffer.rows * cellSize;

    return Scaffold(
      appBar: AppBar(title: const Text('BoolGridPainter Demo')),
      body: Center(
        child: SizedBox(
          width: w,
          height: h,
          child: CustomPaint(
            painter: BoolGridPainter(
              lcdbuffer: _lcdbuffer,
              cellSize: cellSize,
              trueColor: Colors.black,
              falseColor: Colors.white,
              borderColor: Colors.grey,
            ),
          ),
        ),
      ),
    );
  }
}
