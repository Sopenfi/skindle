// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:skindle/widgets/call_to_action/playerdle_button.dart';
//import 'package:skindle/widgets/alpha_bg/alpha_bg.dart';
//import 'package:skindle/widgets/call_to_action/skindle_button.dart';
import 'package:skindle/widgets/centered_view/centered_view.dart';
import 'package:skindle/widgets/navigation_bar/navigation_bar.dart';

Color c1 = const Color(0xFFE38617);
Color c2 = const Color(0xFF1E202F);

/// todo
/// Fix fonts DONE
/// Fix collection years DONE
/// make daily mode and infinite mode
/// animations?
/// knifedle
/// Add is active box
/// add explanation on each box
/// Make playable by keyboard only

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            'assets/CSBACKGROUND.jpg',
          ),
          fit: BoxFit.cover,
        ),
      ),
      child: Scaffold(
        backgroundColor: const Color.fromARGB(160, 0, 0, 0),
        body: CenteredView(
          child: Column(
            children: <Widget>[
              NavigationBaari(),
              SizedBox(height: 10),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                        image: DecorationImage(
                          image: AssetImage('assets/player.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    PlayerdleButton('PLAYERDLE', 'daily'),
                  ]),
              SizedBox(height: 10),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.0),
                        image: DecorationImage(
                          image: AssetImage('assets/player.png'),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    PlayerdleButton('PLAYERDLE Infinite', 'infinite'),
                  ]),
            ],
          ),
        ),
      ),
    );
  }
}
