import 'package:flutter/material.dart';

class PlantInfo extends StatelessWidget {
 final String title;
  final String value;
   const PlantInfo({super.key,required this.title,required this.value});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        '$title : $value',
        style: Theme.of(context).textTheme.bodyLarge,
      ),
    );
  }
}
