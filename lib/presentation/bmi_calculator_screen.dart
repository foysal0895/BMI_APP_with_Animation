import 'package:bmi_app/presentation/Widgets/bmi_result_card.dart';
import 'package:flutter/material.dart';

import 'Widgets/bmi_reference_table.dart';
import 'Widgets/input_card.dart';

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});


  @override
  State<BmiCalculatorScreen> createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  double? _bmi;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("BMI Calculator"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              TextFormFieldCard(
                onCalculate: (value) {
                  setState(() {
                    _bmi = value;
                  });
                },
              ),
              if (_bmi != null) ...[
                SizedBox(height: 12),
                BmiGauge(bmi: _bmi!),
              ],
              SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("BMI Categories",style: TextStyle(
                        fontSize: 16,fontWeight: FontWeight.w700
                      ),),
                      Column(
                        children: [
                          SizedBox(height: 12,),
                          BMIReferenceTableCard(
                            child: '< 18.5',
                            child1: 'Underweight',
                            color:Colors.green,
                           ),
                          SizedBox(height: 8,),
                          BMIReferenceTableCard(
                            child: '18.5 - 24.9',
                            child1: 'Normal weight',
                            color:Colors.indigo,
                          ),
                          SizedBox(height: 8,),
                          BMIReferenceTableCard(
                            child: '25 - 29.9',
                            child1: 'Overweight',
                            color:Colors.blue,
                          ),
                          SizedBox(height: 8,),
                          BMIReferenceTableCard(
                            child: '> 30',
                            child1: 'Obese',
                            color:Colors.red,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }



}




