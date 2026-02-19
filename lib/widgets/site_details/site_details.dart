import 'package:flutter/material.dart';

class SiteDetails extends StatelessWidget {
  const SiteDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 600,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            'CS2\nSKINDLE', style: TextStyle(fontWeight: FontWeight.w800, height: 0.8,fontSize: 80),
            ),
            SizedBox(height: 30,),
            Text('Guess the skin, the player and the map, each of their on game.',style: TextStyle(fontSize: 21, height: 1.7,))
        ],
      ),
    );
  }
}