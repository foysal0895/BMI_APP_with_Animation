import 'package:flutter/material.dart';
import 'package:gauge_indicator/gauge_indicator.dart';

class BmiGauge extends StatelessWidget {
  final double bmi;

  const BmiGauge({super.key, required this.bmi});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Your BMI",
          style: TextStyle(fontSize: 18, color: Colors.grey),
        ),

        const SizedBox(height: 10),

        Text(
          bmi.toStringAsFixed(1),
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          _getStatus(bmi),
          style: TextStyle(
            fontSize: 18,
            color: _getStatusColor(bmi),
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 20),

        SizedBox(
          height: 100,
          child: AnimatedRadialGauge(
            duration: const Duration(seconds: 1),
            curve: Curves.easeInOut,
            value: bmi,
            axis: GaugeAxis(
              min: 10,
              max: 40,
              sweepDegrees: 180,
              style: const GaugeAxisStyle(
                thickness: 20,
                background: Color(0xFFEFEFEF),
              ),
              zones: [
                GaugeZone(from: 10, to: 18.5, color: Colors.blue),
                GaugeZone(from: 18.5, to: 25, color: Colors.green),
                GaugeZone(from: 25, to: 30, color: Colors.orange),
                GaugeZone(from: 30, to: 40, color: Colors.red),
              ],
              pointer: const GaugePointer.triangle(
                width: 20,
                height: 20,
                color: Colors.black,
              ),
            ),
          )
        ),
      ],
    );
  }

  String _getStatus(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal weight";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  Color _getStatusColor(double bmi) {
    if (bmi < 18.5) return Colors.blue;
    if (bmi < 25) return Colors.green;
    if (bmi < 30) return Colors.orange;
    return Colors.red;
  }
}
