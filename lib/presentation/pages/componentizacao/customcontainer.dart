import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  final dynamic color;

const CustomContainer({super.key, required this.color});
@override
Widget build (BuildContext context) {
return Container(
color:
color,
width:
100,
height:
100,
);

}
}