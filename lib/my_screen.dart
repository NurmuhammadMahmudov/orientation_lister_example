import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

enum StableOrientation { portrait, landscape }

class MyScreen extends StatefulWidget {
  const MyScreen({super.key});

  @override
  State<MyScreen> createState() => _MyScreenState();
}

class _MyScreenState extends State<MyScreen> {
  StreamSubscription<AccelerometerEvent>? _subscription;

  StableOrientation? _currentOrientation;

  static const double _gravity = 9.8;
  static const double _tolerance = .5;

  @override
  void initState() {
    super.initState();
    _listenToSensor();
  }

  void _listenToSensor() {
    _subscription = accelerometerEventStream().listen((event) {
      final x = event.x;
      final y = event.y;

      StableOrientation? detected;

      if (y > _gravity - _tolerance && x.abs() < _tolerance) {
        detected = StableOrientation.portrait;
      } else if (x > (_gravity - _tolerance) && y.abs() < _tolerance) {
        detected = StableOrientation.landscape;
      } else {
        return;
      }

      if (detected != _currentOrientation) {
        _currentOrientation = detected;

        if (detected == StableOrientation.portrait) {
          _onPortrait();
        } else {
          _onLandscape();
        }

        setState(() {});
      }
    });
  }

  void _onPortrait() {
    debugPrint('✅ SENSOR: TO‘G‘RI PORTRAIT');
  }

  void _onLandscape() {
    debugPrint('✅ SENSOR: TO‘G‘RI LANDSCAPE');
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          _currentOrientation == null
              ? 'Noma’lum holat'
              : _currentOrientation == StableOrientation.portrait
              ? 'TO‘G‘RI PORTRAIT'
              : 'TO‘G‘RI LANDSCAPE',
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
