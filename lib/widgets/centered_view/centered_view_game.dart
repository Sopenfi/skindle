import 'package:flutter/material.dart';

class CenteredViewGame extends StatelessWidget {
  final Widget child;
  const CenteredViewGame({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 600,),
      //color: const Color.fromARGB(43, 244, 67, 54),
      //alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1000),
        //BoxDecoration
        
        child: child,
      ),
    );
  }
}