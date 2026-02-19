import 'package:flutter/material.dart';

Color c1 = const Color(0xFFE38617);
Color c2 = const Color(0xFF1E202F);

class PlayerdleButton extends StatelessWidget {
  final String title;
  final String gameMode;
  const PlayerdleButton(this.title, this.gameMode, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 250,
        height: 80,
        //alignment: Alignment.center,
        //decoration: BoxDecoration(
        //  color: c2,
        //  borderRadius: BorderRadius.circular(10),
        //),
        child: ElevatedButton(
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(c2),
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  side: BorderSide(color: c1) // Adjust the radius as needed
                  ),
            ),
          ),
          child: Text(
            title,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.w800,
              color: c1,
            ),
          ),
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/playerdlepage',
              arguments: gameMode,
            );
          },
        ));
  }
}
