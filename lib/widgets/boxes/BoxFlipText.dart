import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);
const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

class BoxFlipText extends StatelessWidget {
  final String data;
  final String right;
  final int delay;
  final int guessNumber;
  final double size;

  BoxFlipText(this.data, this.delay, this.right, this.guessNumber, this.size,
      {Key? key})
      : super(key: key ?? ValueKey('$data-$right-$guessNumber'));

  @override
  Widget build(BuildContext context) {
    if (data == right) {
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
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        data,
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
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        data,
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
          autoFlipDuration: Duration(
              milliseconds:
                  delay), // The flip effect will work automatically after the 2 seconds
        ),
      );
    }
  }
}
