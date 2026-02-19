import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);
const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

class BoxFlipFlag extends StatelessWidget {
  final String data;
  final String right;
  final int delay;
  final int guessNumber;
  final double boxSize;

  BoxFlipFlag(this.data, this.delay, this.right, this.guessNumber, this.boxSize,
      {Key? key})
      : super(key: key ?? ValueKey('$data-$right-$guessNumber'));

  @override
  Widget build(BuildContext context) {
    double scaleBetween(
        double x, double xMin, double xMax, double yMin, double yMax) {
      return yMin + ((x - xMin) / (xMax - xMin)) * (yMax - yMin);
    }

    final double paddingValue = scaleBetween(boxSize, 60, 100, 5, 18);
    print(paddingValue);
    if (data == right && data.startsWith('http')) {
      return SizedBox(
        width: boxSize,
        height: boxSize,
        //alignment: Alignment.center,
        child: FlipCard(
          flipOnTouch: false,
          fill: Fill.fillBack,
          direction: FlipDirection.HORIZONTAL,
          side: CardSide.FRONT,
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
              child: Card(
                color: const Color.fromARGB(0, 0, 0, 0),
                clipBehavior: Clip.antiAliasWithSaveLayer,
                child: Padding(
                  padding: EdgeInsets.all(paddingValue),
                  child: Image.network(
                    data,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          autoFlipDuration: Duration(milliseconds: delay),
        ),
      );
    } else {
      return SizedBox(
        width: boxSize,
        height: boxSize,
        //alignment: Alignment.center,
        child: FlipCard(
          flipOnTouch: false,
          fill: Fill.fillBack,
          direction: FlipDirection.HORIZONTAL,
          side: CardSide.FRONT,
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
              child: Card(
                color: const Color.fromARGB(0, 0, 0, 0),
                clipBehavior: Clip.antiAliasWithSaveLayer,
                child: Padding(
                  padding: EdgeInsets.all(paddingValue),
                  child: Image.network(
                    data,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ),
          autoFlipDuration: Duration(milliseconds: delay),
        ),
      );
    }
  }
}
