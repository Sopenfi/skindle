import 'package:flutter/material.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);
const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

class BoxRegion extends StatelessWidget {
  final String region;
  final String rightRegion;
  final double size;

  const BoxRegion(
    this.region,
    this.rightRegion,
    this.size, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //OIKEIN
    if (region == rightRegion) {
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
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      region,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Noto',
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      //VÄÄRIN
    } else {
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
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      region,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontFamily: 'Noto',
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }
}
