import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:flip_card/flip_card.dart';

const Color c1 = Color.fromARGB(255, 227, 134, 23);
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

class BoxFlipListRole extends StatelessWidget {
  final List guess;
  final List right;
  final int delay;
  final int guessNumber;
  final double size;

  BoxFlipListRole(
      this.guess, this.delay, this.right, this.guessNumber, this.size,
      {Key? key})
      : super(key: key ?? ValueKey('$guess-$right-$guessNumber'));

  @override
  Widget build(BuildContext context) {
    //OIKEIN
    //print("guess $guess");
    //print("right $right");
    if (areListsEqual(guess, right)) {
      return SizedBox(
        width: size,
        height: size,
        child: FlipCard(
          flipOnTouch: false,
          fill: Fill
              .fillBack, // Fill the back side of the card to make in the same size as the front.
          direction: FlipDirection.HORIZONTAL, // default
          side: CardSide.FRONT, // The side to initially display.
          front: Card(
            semanticContainer: true,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Image.asset('assets/cardback.png'),
          ),
          back: Card(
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
          ),
          autoFlipDuration: Duration(
              milliseconds:
                  delay), // The flip effect will work automatically after the 2 seconds
        ),
      );
      //OSITTAIN OIKEIN
    } else if (guess.any((element) => right.contains(element))) {
      return SizedBox(
        width: size,
        height: size,
        child: FlipCard(
          flipOnTouch: false,
          fill: Fill
              .fillBack, // Fill the back side of the card to make in the same size as the front.
          direction: FlipDirection.HORIZONTAL, // default
          side: CardSide.FRONT, // The side to initially display.
          front: Card(
            semanticContainer: true,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Image.asset('assets/cardback.png'),
          ),
          back: Card(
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
              child: Padding(
                padding: const EdgeInsets.all(5.0),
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
          ),
          autoFlipDuration: Duration(
              milliseconds:
                  delay), // The flip effect will work automatically after the 2 seconds
        ),
      );
    } else {
      return SizedBox(
        width: size,
        height: size,
        child: FlipCard(
          flipOnTouch: false,
          fill: Fill
              .fillBack, // Fill the back side of the card to make in the same size as the front.
          direction: FlipDirection.HORIZONTAL, // default
          side: CardSide.FRONT, // The side to initially display.
          front: Card(
            semanticContainer: true,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Image.asset('assets/cardback.png'),
          ),
          back: Card(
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
                    for (String role in guess)
                      SizedBox(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            Text(role,
                                style: const TextStyle(
                                    fontFamily: 'Noto',
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold))
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          autoFlipDuration: Duration(
              milliseconds:
                  delay), // The flip effect will work automatically after the 2 seconds
        ),
      );
    }
  }
}
