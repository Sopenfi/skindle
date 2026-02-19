import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);
const Color red = Color(0xFFdd081d);
const Color green = Color.fromARGB(255, 0, 194, 72);

IoniconsData getIcon(int data, int right) {
  if (data > right) {
    return Ionicons.caret_down;
  } else {
    return Ionicons.caret_up;
  }
}

class BoxNumber extends StatelessWidget {
  final int data;
  final int right;
  final double size;

  const BoxNumber(
    this.data,
    this.right,
    this.size, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //OIKEIN
    if (data == right) {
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                    textAlign: TextAlign.center,
                    data.toString(),
                    style: const TextStyle(
                      fontSize: 20,
                    ))
              ],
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
          semanticContainer: true,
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
                  Icon(
                    getIcon(data, right),
                    size: size / 3,
                  ),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      data.toString(),
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: size / 4,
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
