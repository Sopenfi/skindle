// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:skindle/classes/player.dart';
import 'package:skindle/widgets/boxes/BoxBool%20copy.dart';
import 'package:skindle/widgets/boxes/BoxFlipBool.dart';
import 'package:skindle/widgets/boxes/BoxFlipText.dart';
import 'package:skindle/widgets/boxes/boxFlipFlag.dart';
import 'package:skindle/widgets/boxes/boxFlipImage.dart';
import 'package:skindle/widgets/boxes/boxFlipList.dart';
import 'package:skindle/widgets/boxes/boxFlipListRole.dart';
import 'package:skindle/widgets/boxes/boxFlipNumber.dart';
import 'package:skindle/widgets/boxes/boxRegion.dart';
import 'package:skindle/widgets/boxes/boxFlag.dart';
import 'package:skindle/widgets/boxes/boxImage.dart';
import 'package:skindle/widgets/boxes/boxList.dart';
import 'package:skindle/widgets/boxes/boxListRole.dart';
import 'package:skindle/widgets/boxes/boxNumber.dart';
import 'package:skindle/widgets/call_to_action/gamefinished_buttonskindle.dart';
import 'package:skindle/widgets/navigation_bar/navigation_bar_playerdle.dart';
import 'package:skindle/widgets/typefield/smarttextfieldplayer.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);

class PlayerdlePage extends StatefulWidget {
  final String gameMode; // "daily" or "infinite"

  const PlayerdlePage({super.key, required this.gameMode});

  @override
  State<PlayerdlePage> createState() => _PlayerdlePageState();
}

int paivanNumero = 0;

int randomNumber(String gameMode) {
  int randomSeed;
  print(gameMode);
  if (gameMode == "daily") {
    print("generated daily seed");
    randomSeed = generateSeedDaily();
  } else if (gameMode == "infinite") {
    print("generared random seed");
    randomSeed = generateSeedOnRefresh();
  } else {
    throw Exception("Invalid gameMode: $gameMode");
  }

  final random = Random(randomSeed);
  int randomValue = random.nextInt(players.length);
  print("Random number for $gameMode mode: $randomValue");
  paivanNumero = randomValue;
  print("in randomnumebr paivanNumero = ");
  return randomValue;
}

int generateSeedOnRefresh() {
  var intValue = Random().nextInt(0x7fffffff);
  return intValue;
}

int generateSeedDaily() {
  final now = DateTime.now();
  final seedString =
      '${now.year}${now.month.toString().padLeft(2, '0')}${now.day.toString().padLeft(2, '0')}';

  final seedHash = sha256.convert(utf8.encode(seedString)).toString();

  final seed = int.parse(seedHash.substring(0, 8), radix: 16);

  return seed;
}

int getRandomOffset(int seed) {
  print("seedi= $seed");

  final random = Random(seed);
  print("random= $random");
  return random.nextInt(100);
}

int getDayOfYear(DateTime date) {
  DateTime startOfYear = DateTime(date.year, 1, 1);
  Duration difference = date.difference(startOfYear);
  return difference.inDays +
      1; // Adding 1 because we want 1-based day of the year
}

Checkskin(skin) {
  if (players.isEmpty) {
    print("players on tyhja");
  } else if (players
      .contains(players.firstWhere((item) => item.name == skin))) {
    final model = players.firstWhere((item) => item.name == skin);
    print(model.name);
    return model;
  } else {
    print("returnaa nullin");
    return "tyhja";
  }
}

List<Player> players = [];

class _PlayerdlePageState extends State<PlayerdlePage> {
  bool apiCallCompleted = false;
  bool gameFinished = false;
  List<Player> guesses = [];
  List<Player> guesses2 = [];
  List<Player> guesses3 = [];
  List<Player> guessesR = [];
  List<Player> all = [];
  List<Player> arvattava = [];
  bool hint1 = false;
  bool hint2 = false;
  int paivanNumero = 0;

  @override
  void initState() {
    super.initState();
    //randomNumber();
    // Your initialization code here
    print('Page is loaded, initState called');
    initializePage();
  }

  Future<void> readJson() async {
    final String response =
        await rootBundle.loadString('assets/playersSpring2026.json');
    List<dynamic> jsonList = await json.decode(response);
    setState(() {
      print("taalla");
      List<Player> playersList =
          jsonList.map((json) => Player.fromJson(json)).toList();
      players = playersList;
      int len = players.length;
      print("$len players loaded");
      Random random = Random();
      randomNumber(widget.gameMode);
      players[random.nextInt(77)];
      arvattava.add(players[randomNumber(widget.gameMode)]);
    });
  }

  Future<void> initializePage() async {
    await readJson();
    setState(() {
      apiCallCompleted = true;
    });
  }

  void addToMyList(String input) {
    setState(() {
      var skini = Checkskin(input);
      if (skini != null) {
        guesses.add(skini);
        guessesR = guesses.reversed.toList();
        guesses3 = guesses2;
      } else {
        print('Skin not found :(');
      }
    });
  }

  String userInput = "";
  void handleUserInput(String input) {
    setState(() {
      userInput = input; // Store input in state variable
    });
    print("Received input: $input"); // Debug print
  }

  @override
  Widget build(BuildContext context) {
    bool gameFinished = guesses.any((guess) => guess.name == arvattava[0].name);
    if (!apiCallCompleted) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Loading the players...'),
        ),
      );
    } else {
      return Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/katowice.jpeg',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Scaffold(
          backgroundColor: Color.fromARGB(220, 0, 0, 0),
          body: SingleChildScrollView(
            //backgroundColor: Color.fromARGB(50, 0, 0, 0),
            child: Column(
              children: <Widget>[
                SizedBox(height: 60),
                NavigationBarPlayer(),
                SizedBox(height: 20),
                SizedBox(
                    width: 1000,
                    height: 50,
                    child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          if (gameFinished == false)
                            SizedBox(
                                width: 300,
                                height: 50,
                                child: SmartFieldPlayer(
                                    onAddToList: addToMyList, lista: players))
                          else
                            Row(
                              children: <Widget>[
                                Text(
                                  "You got it!    ",
                                  style: TextStyle(
                                      fontSize: 25,
                                      color: c1,
                                      fontWeight: FontWeight.bold,
                                      fontFamily: "Noto"),
                                ),
                                SkindleGameFinished(),
                              ],
                            )
                        ])),

                if (guesses.length >= 3 && hint1 == false)
                  SizedBox(height: 20), // HINT 1
                if (guesses.length >= 3 && hint1 == false)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: c2,
                        textStyle: const TextStyle(fontSize: 20, color: c1)),
                    onPressed: () {
                      setState(() {
                        hint1 = true;
                      });
                    },
                    child: const Text('Hint: name'),
                  ),
                if (hint1) SizedBox(height: 24),
                if (hint1)
                  Text(
                      style: TextStyle(
                          fontSize: 30,
                          color: c1,
                          fontFamily: "Noto",
                          fontWeight: FontWeight.bold),
                      arvattava[0].playerName),
                if (guesses.length >= 5 && hint2 == false)
                  SizedBox(height: 20), // HINT 2
                if (guesses.length >= 5 && hint2 == false)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: c2,
                        textStyle: const TextStyle(fontSize: 20, color: c1)),
                    onPressed: () {
                      setState(() {
                        hint2 = true;
                      });
                    },
                    child: const Text('Hint: image'),
                  ),

                if (hint2)
                  SizedBox(
                    height: 200,
                    width: 200,
                    child: Card(
                      color: c2,
                      elevation: 20,
                      child: Image.network(
                        arvattava[0].image,
                      ),
                    ),
                  ),
                if (guesses.isNotEmpty)
                  LayoutBuilder(builder: (context, constraints) {
                    final screenWidth = constraints.maxWidth;
                    final showAllBoxes = screenWidth > 650;
                    final boxWidth =
                        (constraints.maxWidth / 9).clamp(60.0, 100.0);

                    return Column(
                      children: [
                        SizedBox(height: 20),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 0.0,
                          children: [
                            if (showAllBoxes) ...[
                              _buildSizedBoxWithText("Player", boxWidth),
                              _buildSizedBoxWithText("Age", boxWidth),
                              _buildSizedBoxWithText("MVPs", boxWidth),
                              _buildSizedBoxWithText(
                                  "Times in top 20", boxWidth),
                              _buildSizedBoxWithText("Playing", boxWidth),
                              _buildSizedBoxWithText("Role", boxWidth),
                              _buildSizedBoxWithText("Region", boxWidth),
                              _buildSizedBoxWithText("Country", boxWidth),
                              _buildSizedBoxWithText("Team", boxWidth),
                            ] else ...[
                              _buildSizedBoxWithText("Player", boxWidth),
                              _buildSizedBoxWithText("Age", boxWidth),
                              _buildSizedBoxWithText("MVPs", boxWidth),
                              _buildSizedBoxWithText("Region", boxWidth),
                              _buildSizedBoxWithText("Country", boxWidth),
                              _buildSizedBoxWithText("Team", boxWidth),
                            ],
                          ],
                        ),
                        SizedBox(
                          child: Wrap(
                            children: <Widget>[
                              //Box(guess.country, arvattava[0].country),
                              if (showAllBoxes) ...[
                                BoxFlipImage(
                                    guessesR[0].image,
                                    3050,
                                    arvattava[0].image,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipNumber(
                                    guessesR[0].age,
                                    350,
                                    arvattava[0].age,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipNumber(
                                    guessesR[0].mvp,
                                    700,
                                    arvattava[0].mvp,
                                    guessesR.length + 5,
                                    boxWidth),
                                BoxFlipNumber(
                                    guessesR[0].top20,
                                    1050,
                                    arvattava[0].top20,
                                    guessesR.length + 10,
                                    boxWidth),
                                BoxFlipBool(
                                    guessesR[0].active,
                                    1400,
                                    arvattava[0].active,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipListRole(
                                    guessesR[0].role,
                                    1750,
                                    arvattava[0].role,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipText(
                                    guessesR[0].region,
                                    2050,
                                    arvattava[0].region,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipFlag(
                                    guessesR[0].flag,
                                    2400,
                                    arvattava[0].flag,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipList(
                                    guessesR[0].teams,
                                    2750,
                                    arvattava[0].teams,
                                    guessesR.length,
                                    boxWidth),
                              ] else ...[
                                BoxFlipImage(
                                    guessesR[0].image,
                                    2200,
                                    arvattava[0].image,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipNumber(
                                    guessesR[0].age,
                                    350,
                                    arvattava[0].age,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipNumber(
                                    guessesR[0].mvp,
                                    700,
                                    arvattava[0].mvp,
                                    guessesR.length + 5,
                                    boxWidth),
                                BoxFlipText(
                                    guessesR[0].region,
                                    1050,
                                    arvattava[0].region,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipFlag(
                                    guessesR[0].flag,
                                    1400,
                                    arvattava[0].flag,
                                    guessesR.length,
                                    boxWidth),
                                BoxFlipList(
                                    guessesR[0].teams,
                                    1750,
                                    arvattava[0].teams,
                                    guessesR.length,
                                    boxWidth),
                              ],
                            ],
                          ),
                        ),
                        for (Player guess in guessesR.sublist(1))
                          SizedBox(
                            child: Wrap(
                              children: <Widget>[
                                if (showAllBoxes) ...[
                                  //Box(guess.country, arvattava[0].country),
                                  BoxImage(guess.image, arvattava[0].image,
                                      boxWidth),
                                  BoxNumber(
                                      guess.age, arvattava[0].age, boxWidth),
                                  BoxNumber(
                                      guess.mvp, arvattava[0].mvp, boxWidth),
                                  BoxNumber(guess.top20, arvattava[0].top20,
                                      boxWidth),
                                  BoxBool(guess.active, arvattava[0].active,
                                      boxWidth),
                                  BoxListRole(
                                      guess.role, arvattava[0].role, boxWidth),
                                  BoxRegion(guess.region, arvattava[0].region,
                                      boxWidth),
                                  BoxFlag(
                                    guess.flag,
                                    arvattava[0].flag,
                                    boxWidth,
                                  ),
                                  BoxList(guess.teams, arvattava[0].teams,
                                      boxWidth),
                                ] else ...[
                                  BoxImage(guess.image, arvattava[0].image,
                                      boxWidth),
                                  BoxNumber(
                                      guess.age, arvattava[0].age, boxWidth),
                                  BoxNumber(
                                      guess.mvp, arvattava[0].mvp, boxWidth),
                                  BoxRegion(guess.region, arvattava[0].region,
                                      boxWidth),
                                  BoxFlag(
                                      guess.flag, arvattava[0].flag, boxWidth),
                                  BoxList(guess.teams, arvattava[0].teams,
                                      boxWidth),
                                ],
                              ],
                            ),
                          ),
                        SizedBox(height: 100),
                      ],
                    );
                  })
              ], //here
            ),
          ),
        ),
      );
    }
  }
}

Widget _buildSizedBoxWithText(String text, double width) {
  return SizedBox(
    width: width,
    child: Center(
      child: Text(
        text,
        style: TextStyle(
          fontSize: width / 8,
          color: c1,
        ),
        textAlign: TextAlign.center,
      ),
    ),
  );
}
