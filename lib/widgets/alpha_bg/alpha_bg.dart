import 'package:flutter/material.dart';

Color c1 = const Color(0xFFE38617);
Color c2 =  const Color(0xFF1E202F);

class AlphaBG extends StatelessWidget {
  const AlphaBG({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color.fromARGB(92, 7, 34, 124),
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: const Text('Guess the skin, the player and the map, each of their on game.',style: TextStyle(fontSize: 21, height: 1.7,)),
        
      ),
    );
  }
}