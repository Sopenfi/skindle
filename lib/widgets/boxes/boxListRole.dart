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

bool areListsEqual(List<dynamic> list1, List<dynamic> list2) {
  if (list1.length != list2.length) {
    return false;
  }

  for (int i = 0; i < list1.length; i++) {
    if (list1[i] != list2[i]) {
      return false;
    }
  }

  return true;
}

class BoxListRole extends StatelessWidget {
  final List guess;
  final List right;
  final double size;
  const BoxListRole(this.guess, this.right, this.size, {super.key});

  @override
  Widget build(BuildContext context) {
    //OIKEIN
    print("guess $guess");
    print("right $right");
    if (areListsEqual(guess, right)) {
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
                for (String role in guess)
                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(role,
                            style: const TextStyle(
                                fontSize: 17,
                                fontFamily: 'Noto',
                                fontWeight: FontWeight.bold))
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
      //OSITTAIN OIKEIN
    } else if (guess.any((element) => right.contains(element))) {
      return SizedBox(
        width: size,
        height: size,
        child: Card(
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  c1,
                  Color.fromARGB(255, 126, 75, 13),
                ],
                center: Alignment.center,
                radius: 0.8,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for (String role in guess)
                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(role,
                            style: const TextStyle(
                                fontSize: 17,
                                fontFamily: 'Noto',
                                fontWeight: FontWeight.bold))
                      ],
                    ),
                  ),
              ],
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
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for (String role in guess)
                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(role,
                            style: const TextStyle(
                                fontSize: 17,
                                fontFamily: 'Noto',
                                fontWeight: FontWeight.bold))
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
    }
  }
}
