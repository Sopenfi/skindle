import 'package:flutter/material.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);
const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

class BoxPlayer extends StatelessWidget {
  final String data;
  final String right;
  final double size;

  const BoxPlayer(
    this.data,
    this.right,
    this.size, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //OIKEIN JA KUVA
    if (data == right && data.startsWith('http')) {
      return SizedBox(
        width: size,
        height: size,
        child: Card(
          color: green,
          semanticContainer: true,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          child: Image.network(
            data,
          ),
        ),
      );
    } else if (data == right) {
      //OIKEIN JA TEKSTI
      return SizedBox(
        width: size,
        height: size,
        child: Card(
            color: green,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                    textAlign: TextAlign.center,
                    data,
                    style: const TextStyle(
                      fontSize: 10,
                    ))
              ],
            )),
      );
    } else if (data != right && data.startsWith('http')) {
      //VÄÄRIN JA KUVA
      return SizedBox(
        width: size,
        height: size,
        child: Card(
            semanticContainer: true,
            clipBehavior: Clip.antiAliasWithSaveLayer,
            color: red,
            child: Image.network(
              data,
            )),
      );
    } else {
      //VÄÄRIN JA TEKSTI
      return SizedBox(
        width: size,
        height: size,
        child: Card(
            color: red,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                    textAlign: TextAlign.center,
                    data,
                    style: const TextStyle(
                      fontSize: 10,
                    ))
              ],
            )),
      );
    }
  }
}
