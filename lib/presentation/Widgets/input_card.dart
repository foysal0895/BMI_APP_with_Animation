import 'package:flutter/material.dart';

class TextFormFieldCard extends StatefulWidget {
  final Function(double) onCalculate;
  const TextFormFieldCard({super.key, required this.onCalculate});

  @override
  State<TextFormFieldCard> createState() => _TextFormFieldCardState();
}

class _TextFormFieldCardState extends State<TextFormFieldCard> {

  final TextEditingController _heightTEController = TextEditingController();
  final TextEditingController _weightTEController= TextEditingController();
  final GlobalKey<FormState>_formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                keyboardType:TextInputType.number,
                controller: _heightTEController,
                decoration: InputDecoration(
                  hintText: "Height",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter height";
                  }
                  return null;
                },
              ),
              SizedBox(height: 8),
              TextFormField(
                keyboardType:TextInputType.number,
                controller: _weightTEController,
                decoration: InputDecoration(
                  hintText: "Weight",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter weight";
                  }
                  return null;
                },
              ),
              SizedBox(height: 12,),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed:_onTapCalculateBMI,
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all(Colors.indigo),
                    shape: WidgetStateProperty.all(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  child: const Text("Calculate BMI"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  void _onTapCalculateBMI() {
    if (!_formKey.currentState!.validate()) return;

    final height = double.tryParse(_heightTEController.text);
    final weight = double.tryParse(_weightTEController.text);

    if (height == null || weight == null || height == 0) return;

    final heightM = height / 100;
    final bmi = weight / (heightM * heightM);

    widget.onCalculate(bmi);
    debugPrint("BMI = $bmi");
  }
}
