import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _counter = 0;

  void _incrementCounter() {
    _counter++;
    setState(() {});
  }

  void _resetCounter() {
    _counter = 0;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              children: [
                Image.asset(
                  'lib/images/zikirmatik.png',
                  width: 200,
                  height: 200,
                ),
                Positioned(
                  bottom: 122,
                  right: 47,
                  child: Text('$_counter', style: TextStyle(fontSize: 28.0)),
                ),
                _increamentButton(),
                _resetButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Positioned _resetButton() {
    return Positioned(
      bottom: 76,
      right: 51,
      child: GestureDetector(
        onTap: () => _resetCounter(),
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(60)),
        ),
      ),
    );
  }

  Positioned _increamentButton() {
    return Positioned(
      bottom: 15,
      right: 66,
      child: GestureDetector(
        onTap: () => _incrementCounter(),
        child: Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            //color: Colors.red,
            borderRadius: BorderRadius.circular(60),
          ),
        ),
      ),
    );
  }
}
