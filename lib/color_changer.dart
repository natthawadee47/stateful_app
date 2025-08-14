import 'dart:math';

import 'package:flutter/material.dart';

class ColorChanger extends StatefulWidget {
  const ColorChanger({super.key});

  @override
  State<ColorChanger> createState() => _ColorChangerState();
}

class _ColorChangerState extends State<ColorChanger> {
  late Color _currentColor;
  final List<Color> _color = [
    const Color.fromARGB(255, 226, 145, 145),
    Colors.cyan,
    Colors.teal,
    Colors.yellowAccent,
  ];
  final Random _random = Random();

  @override
  void initState(){
    super.initState();
    _currentColor = const Color.fromARGB(255, 226, 143, 171);
  }

  void _changeColor() {
    setState(() {
      _currentColor = _color[_random.nextInt(_color.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: Container(
        color: _currentColor,
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        alignment: Alignment.center,
        child: Text('Tap me'),
      ),
    );
  }
}
