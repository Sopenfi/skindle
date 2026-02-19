import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);
const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

IoniconsData getIcon(int data, int right) {
  if (data > right) {
    return Ionicons.caret_down;
  } else {
    return Ionicons.caret_up;
  }
}

class BoxBool extends StatelessWidget {
  final bool data;
  final bool right;
  final double size;

  const BoxBool(
    this.data,
    this.right,
    this.size, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String veikattu_teksti = "Tyhjää";
    if (this.data) {
      veikattu_teksti = "Active";
    } else {
      veikattu_teksti = "Not active";
    }
    if (data == true && right == true || data == false && right == false) {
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
                      veikattu_teksti,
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
                      veikattu_teksti,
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
