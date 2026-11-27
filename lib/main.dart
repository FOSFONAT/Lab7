import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'RGB Slider',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const ColorSliderScreen(),
    );
  }
}

class ColorSliderScreen extends StatefulWidget {
  const ColorSliderScreen({super.key});

  @override
  State<ColorSliderScreen> createState() => _ColorSliderScreenState();
}

class _ColorSliderScreenState extends State<ColorSliderScreen> {
  int _r = 0;
  int _g = 0;
  int _b = 0;

  Color get _squareColor => Color.fromRGBO(_r, _g, _b, 1);
  Color get _rColor => Color.fromRGBO(_r, 0, 0, 1);
  Color get _gColor => Color.fromRGBO(0, _g, 0, 1);
  Color get _bColor => Color.fromRGBO(0, 0, _b, 1);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(''),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: _squareColor,
              ),
            ),
            const SizedBox(height: 40),
            Text(
              'r: $_r',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Slider(
              value: _r.toDouble(),
              min: 0.0,
              max: 255.0,
              activeColor: _rColor,
              onChanged: (double newValue) {
                setState(() {
                  _r = newValue.round();
                });
              },
            ),
            const SizedBox(height: 40),
            Text(
              'g: $_g',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Slider(
              value: _g.toDouble(),
              min: 0.0,
              max: 255.0,
              activeColor: _gColor,
              onChanged: (double newValue) {
                setState(() {
                  _g = newValue.round();
                });
              },
            ),
            const SizedBox(height: 40),
            Text(
              'b: $_b',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Slider(
              value: _b.toDouble(),
              min: 0.0,
              max: 255.0,
              activeColor: _bColor,
              onChanged: (double newValue) {
                setState(() {
                  _b = newValue.round();
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}