// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);

class NavigationBaari extends StatelessWidget {
  const NavigationBaari({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(color: c1, width: 1)),
            color: c2,
            elevation: 5,
            child: InkWell(
                child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              child: Column(children: <Widget>[
                const Text(
                  'CS2 SKINDLE',
                  style: TextStyle(fontSize: 34, color: c1),
                ),
              ]),
            ))));
  }
}

// ignore: unused_element
class _NavBarItem extends StatelessWidget {
  final String title;
  const _NavBarItem(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(fontSize: 18),
    );
  }
}
