// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);

class SkindleGameFinished extends StatelessWidget {
  const SkindleGameFinished({super.key});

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
                onTap: () {
                  Navigator.pushReplacementNamed(
                    context,
                    '/playerdlepage',
                    arguments: "infinite",
                  );
                },
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
                  child: Column(children: <Widget>[
                    const Text(
                      'Play infinite mode',
                      style: TextStyle(
                        fontSize: 15,
                        color: c1,
                      ),
                    ),
                  ]),
                ))));
  }
}
