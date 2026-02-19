import 'package:flutter/material.dart';

const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

class BoxFlag extends StatelessWidget {
  final String data;
  final String right;
  final double size;

  const BoxFlag(this.data, this.right, this.size, {super.key});

  @override
  Widget build(BuildContext context) {
    double scaleBetween(
        double x, double xMin, double xMax, double yMin, double yMax) {
      return yMin + ((x - xMin) / (xMax - xMin)) * (yMax - yMin);
    }

    final double paddingValue = scaleBetween(size, 60, 100, 5, 18);
    final bool isCorrect = data == right;
    final Color gradientStart = isCorrect ? green : red;
    final Color gradientEnd = isCorrect
        ? const Color.fromARGB(255, 1, 114, 42)
        : const Color.fromARGB(255, 92, 7, 1);

    return SizedBox(
      width: size,
      height: size,
      child: Card(
        clipBehavior: Clip.antiAliasWithSaveLayer,
        child: Container(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              colors: [gradientStart, gradientEnd],
              center: Alignment.center,
              radius: 0.8,
            ),
          ),
          child: Card(
            color: const Color.fromARGB(0, 0, 0, 0),
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Padding(
              padding: EdgeInsets.all(paddingValue),
              child: data.startsWith('http')
                  ? Image.network(
                      data,
                      fit: BoxFit.contain,
                    )
                  : const Icon(
                      Icons.image_not_supported,
                      color: Colors.white,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
