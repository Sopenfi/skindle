import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);
const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

class BoxFlipList extends StatelessWidget {
  final List data;
  final List right;
  final int delay;
  final int guessNumber;
  final double size;

  BoxFlipList(this.data, this.delay, this.right, this.guessNumber, this.size,
      {Key? key})
      : super(key: key ?? ValueKey('$data-$right-$guessNumber'));

  @override
  Widget build(BuildContext context) {
    //OIKEIN
    if (data[0] == right[0]) {
      return SizedBox(
        width: size,
        height: size,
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
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        data[0].toString(),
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
          autoFlipDuration: Duration(milliseconds: delay),
        ),
      );
      //OSITTAIN OIKEIN
    } else if (right.contains(data[0])) {
      return SizedBox(
        width: size,
        height: size,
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
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        data[0].toString(),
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
          autoFlipDuration: Duration(milliseconds: delay),
        ),
      );
    } else {
      return SizedBox(
        width: size,
        height: size,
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
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        data[0].toString(),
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
          autoFlipDuration: Duration(milliseconds: delay),
        ),
      );
    }
  }
}
