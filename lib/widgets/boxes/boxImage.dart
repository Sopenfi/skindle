import 'package:flutter/material.dart';

const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

class BoxImage extends StatelessWidget {
  final String data;
  final String right;
  final double size;

  const BoxImage(this.data, this.right, this.size, {super.key});

  @override
  Widget build(BuildContext context) {
    if (data == right && data.startsWith('http')) {
      return SizedBox(
        width: size,
        height: size,
        child: Card(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  green,
                  Color.fromARGB(255, 1, 114, 42),
                ],
                center: Alignment.center,
                radius: 0.8,
              ),
            ),
            child: Image.network(
              data,
            ),
          ),
        ),
      );
    } else if (data != right && data.startsWith('http')) {
      //VÄÄRIN JA KUVA
      return SizedBox(
        width: size,
        height: size,
        child: Card(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  red,
                  Color.fromARGB(255, 92, 7, 1),
                ],
                center: Alignment.center,
                radius: 0.8,
              ),
            ),
            child: Image.network(
              data,
            ),
          ),
        ),
      );
    } else if (data == right && data.startsWith('assets')) {
      return SizedBox(
        width: size,
        height: size,
        child: Card(
            semanticContainer: true,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            color: green,
            child: Image.asset(data)),
      );
    } else {
      return SizedBox(
        width: size,
        height: size,
        child: Card(
            semanticContainer: true,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            color: red,
            child: Image.asset(data)),
      );
    }
  }
}
