import 'package:flutter/material.dart';

class BMIReferenceTableCard extends StatelessWidget {
  const BMIReferenceTableCard({
    super.key, required this.child, required this.child1, required this.color,
  });

  final String child;
  final String child1;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(backgroundColor:color,radius: 8,),
        SizedBox(width: 8,),
        Expanded(child: Text(child)),
        SizedBox(width: 48,),
        Text(child1,style: TextStyle(color: Colors.grey),),
      ],
    );
  }
}