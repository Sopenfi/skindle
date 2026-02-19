import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);
const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

Color hexToColor(String hexColor) {
  // Remove the '#' symbol if it exists
  hexColor = hexColor.replaceAll("#", "");

  // Parse the hex color string to an integer
  int hexValue = int.parse(hexColor, radix: 16);
  return Color(0xFF000000 + hexValue);
  // Use the Color class to create a Color object
}

const List<String> raritys = [
  'Consumer Grade',
  'Industrial Grade',
  'Mil-Spec Grade',
  'Restricted',
  'Classified',
  'Covert',
  'Contraband',
];

IoniconsData getIcon(String data, String right) {
  var i = 0;
  for (String obj in raritys) {
    i++;
    if (obj == data) {
      break;
    }
  }
  var j = 0;
  for (String obj2 in raritys) {
    j++;
    if (obj2 == right) {
      break;
    }
  }
  if (i > j) {
    return Ionicons.caret_down;
  } else if (i < j) {
    return Ionicons.caret_up;
  } else {
    return Ionicons.qr_code_outline;
  }
}

class Box extends StatelessWidget {
  final String data;
  final String right;
  final String? vari;

  const Box(this.data, this.right, {Key? key, this.vari}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //OIKEIN JA VÄRI
    if (data == right && vari != null) {
      return SizedBox(
        width: 100,
        height: 100,
        child: Card(
          color: green,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                Ionicons.checkmark,
                color: hexToColor(vari!),
                size: 50,
              ),
              Text(
                data,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Noto',
                  fontWeight: FontWeight.bold,
                  color: hexToColor(vari!),
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      );
    }
    //VÄÄRIN JA VÄRI
    else if (data != right && vari != null) {
      if (vari != "#eb4b4b") {
        return SizedBox(
          width: 100,
          height: 100,
          child: Card(
              color: red,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    getIcon(data, right),
                    color: hexToColor(vari!),
                    size: 50,
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    data,
                    style: TextStyle(
                      fontFamily: 'Noto',
                      fontWeight: FontWeight.bold,
                      color: hexToColor(vari!),
                      fontSize: 15,
                    ),
                  )
                ],
              )),
        );
      } else {
        return SizedBox(
          width: 100,
          height: 100,
          child: Card(
              color: red,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    getIcon(data, right),
                    color: Colors.black,
                    size: 50,
                  ),
                  Text(
                    textAlign: TextAlign.center,
                    data,
                    style: const TextStyle(
                      fontFamily: 'Noto',
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 15,
                    ),
                  )
                ],
              )),
        );
      }
    }
    //OIKEIN JA KUVA
    else if (data == right && data.startsWith('http')) {
      return SizedBox(
        width: 100,
        height: 100,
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
        width: 100,
        height: 100,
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
                      fontFamily: 'Noto',
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ))
              ],
            )),
      );
    } else if (data != right && data.startsWith('http')) {
      //VÄÄRIN JA KUVA
      return SizedBox(
        width: 100,
        height: 100,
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
        width: 100,
        height: 100,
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
                      fontFamily: 'Noto',
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ))
              ],
            )),
      );
    }
  }
}
