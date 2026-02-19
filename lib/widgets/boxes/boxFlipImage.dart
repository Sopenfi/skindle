import 'package:flip_card/flip_card.dart';
import 'package:flutter/material.dart';

const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);
const Color c2 = Color(0xFF1E202F);
const Color c1 = Color(0xFFE38617);
const double pi = 3.1415926535897932;

class BoxFlipImage extends StatelessWidget {
  final String data;
  final String right;
  final int delay;
  final int guessNumber;
  final double size;

  BoxFlipImage(this.data, this.delay, this.right, this.guessNumber, this.size,
      {Key? key})
      : super(key: key ?? ValueKey('$data-$right-$guessNumber'));

  @override
  Widget build(BuildContext context) {
    if (data == right && data.startsWith('http')) {
      return SizedBox(
        width: size,
        height: size,
        child: FlipCard(
          flipOnTouch: false,
          fill: Fill.fillBack,
          direction: FlipDirection.HORIZONTAL,
          side: CardSide.FRONT,
          front: Card(
            color: c1,
            semanticContainer: true,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background image
                Image.asset(
                  'assets/orangeback.png',
                  fit: BoxFit.cover,
                ),
                // Network image on top
                Image.network(
                  data,
                  fit: BoxFit.cover,
                ),
              ],
            ),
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
              child: Image.network(
                data,
              ),
            ),
          ),
          autoFlipDuration: Duration(milliseconds: delay),
        ),
      );
    } else if (data != right && data.startsWith('http')) {
      //VÄÄRIN JA KUVA
      return SizedBox(
        width: size,
        height: size,
        child: FlipCard(
          flipOnTouch: false,
          fill: Fill.fillBack,
          direction: FlipDirection.HORIZONTAL,
          side: CardSide.FRONT,
          front: Card(
            color: c1,
            semanticContainer: true,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background image
                Image.asset(
                  'assets/orangeback.png',
                  fit: BoxFit.cover,
                ),
                // Network image on top
                Image.network(
                  data,
                  fit: BoxFit.cover, // Covers the area without distortion
                ),
              ],
            ),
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
              child: Image.network(
                data,
              ),
            ),
          ),
          autoFlipDuration: Duration(milliseconds: delay),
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
