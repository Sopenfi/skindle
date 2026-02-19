// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:flutter/material.dart';
import 'package:skindle/classes/case.dart';
import 'package:skindle/classes/skin.dart';
import 'package:skindle/widgets/boxes/box.dart';
import 'package:skindle/widgets/boxes/boxCrate.dart';
import 'package:skindle/widgets/call_to_action/gamefinished_buttonskindle.dart';
import 'package:skindle/widgets/navigation_bar/navigation_bar_game.dart';
import 'package:skindle/widgets/typefield/smarttextfieldskin.dart';
import 'package:http/http.dart' as http;

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);

class SkindlePage extends StatefulWidget {
  const SkindlePage({super.key});

  @override
  State<SkindlePage> createState() => _SkindlePageState();
}

bool apiCallCompleted = false;
List<Skin> guesses = [];
List<Skin> guesses2 = guesses.reversed.toList();
List<Skin> guesses3 = [];
List<Skin> all = [];
List<Skin> arvattava = [];
List<Case> allCases = [];

int paivanNumero = 0;
bool hint1 = false;
bool hint2 = false;

void randomNumber() {
  int randomSeed = generateSeedOnRefresh();

  int randomValue = getRandomOffset(randomSeed);

  print("Random number for today: $randomValue");
  paivanNumero = randomValue;
}

int generateSeedOnRefresh() {
  var intValue = Random().nextInt(1500);
  return intValue;
}

int generateSeed() {
  DateTime currentDate = DateTime.now();
  print(currentDate);
  String dateString = currentDate.toIso8601String().split("T")[0];
  print(dateString);
  var bytes = utf8.encode(dateString);
  var digest = sha256.convert(bytes);
  BigInt number = BigInt.parse(digest.toString(), radix: 16);
  //int seed = digest.bytes.reduce((a, b) => a + b);
  print(digest.toString());
  print(number.toInt());
  //print("seedi");
  //print(seed);
  return number.toInt();
}

int getRandomOffset(int seed) {
  final random = Random(seed);
  return random.nextInt(1635);
}

int getDayOfYear(DateTime date) {
  DateTime startOfYear = DateTime(date.year, 1, 1);
  Duration difference = date.difference(startOfYear);
  return difference.inDays + 1;
}

Future<void> callApi() async {
  if (all.isEmpty) {
    print("Starting to load skins");
    var response = await http.get(Uri.parse(
      "https://raw.githubusercontent.com/ByMykel/CSGO-API/main/public/api/en/skins.json",
    ));
    var responseLaatikot = await http.get(Uri.parse(
      "https://raw.githubusercontent.com/ByMykel/CSGO-API/main/public/api/en/crates.json",
    ));

    List<dynamic> parsedListLaatikotJson = jsonDecode(responseLaatikot.body);
    List<Case> itemsListLaatikot = List<Case>.from(
        parsedListLaatikotJson.map<Case>((dynamic i) => Case.fromJson(i)));

    allCases = itemsListLaatikot;

    List<dynamic> parsedListJson = jsonDecode(response.body);
    Set<String> uniqueNames = {}; // To keep track of unique names
    List<Skin> itemsList = [];

    for (var i in parsedListJson) {
      Skin skin = Skin.fromJson(i);
      if (!uniqueNames.contains(skin.name)) {
        itemsList.add(skin);
        uniqueNames.add(skin.name);
      }
    }

    all = itemsList;
    final random = Random();
    int next(int min, int max) => min + random.nextInt(max - min);
    var numberOfSkins = all.length;
    //arvattava.add(itemsList[paivanNumero]); // UNCOMMENT FOR GAME
    arvattava.add(itemsList[paivanNumero]); // COMMENT FOR GAME
    //arvattava.add(itemsList[0]);
    print(arvattava[0].image);
    //print(arvattava[0].desc);
    print(arvattava[0].clue);
    print("Skins loaded succesfully");
    print("number of skins is $numberOfSkins");
  }
}

Checkskin(skin) {
  if (all.isEmpty) {
    print("all on tyhja");
  } else if (all.contains(all.firstWhere((item) => item.name == skin))) {
    final model = all.firstWhere((item) => item.name == skin);
    print(model.name);
    return model;
  } else {
    print("returnaa nullin");
    return "tyhja";
  }
}

class _SkindlePageState extends State<SkindlePage> {
  @override
  void initState() {
    super.initState();
    randomNumber();
    // Your initialization code here
    print('Page is loaded, initState called');
    initializePage();
  }

  Future<void> initializePage() async {
    await callApi();
    setState(() {
      apiCallCompleted = true;
    });
  }

  void addToMyList(String input) {
    setState(() {
      var skini = Checkskin(input);
      if (skini != null) {
        guesses.insert(0, skini);
        guesses3 = guesses2;
      } else {
        print('Skin not found :(');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    bool gameFinished = guesses.any((guess) => guess.name == arvattava[0].name);

    if (!apiCallCompleted) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Loading the skins...'),
        ),
      );
    } else {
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
            backgroundColor: Color.fromARGB(50, 0, 0, 0),
            body: SingleChildScrollView(
                //backgroundColor: Color.fromARGB(50, 0, 0, 0),
                child: Column(
              children: <Widget>[
                SizedBox(height: 20),
                NavigationBarGame(),
                SizedBox(height: 20),
                SizedBox(
                    width: 1000,
                    height: 50,
                    child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          if (gameFinished == false)
                            SmartField(onAddToList: addToMyList, lista: all)
                          else
                            Row(
                              children: <Widget>[
                                Text("You got it!    ",
                                    style: TextStyle(
                                        fontSize: 15,
                                        color: c1,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: "Noto")),
                                SkindleGameFinished()
                              ],
                            ) //onAddToList: addToMyList
                        ])),

                if (guesses.length >= 4 && hint1 == false)
                  SizedBox(height: 20), //HINT 1
                if (guesses.length >= 4 && hint1 == false)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: c2,
                        textStyle: const TextStyle(fontSize: 20, color: c1)),
                    onPressed: () {
                      setState(() {
                        hint1 = true;
                      });
                    },
                    child: const Text('Hint: Flavor text'),
                  ),
                if (hint1) SizedBox(height: 5),
                if (hint1)
                  Text(
                      style: TextStyle(
                          fontSize: 30,
                          color: c1,
                          fontFamily: "Noto",
                          fontWeight: FontWeight.bold),
                      arvattava[0].clue),
                if (guesses.length >= 6 && hint2 == false)
                  SizedBox(height: 20), // HINT 2
                if (guesses.length >= 6 && hint2 == false)
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: c2,
                        textStyle: const TextStyle(fontSize: 20, color: c1)),
                    onPressed: () {
                      setState(() {
                        hint2 = true;
                      });
                    },
                    child: const Text('Hint: Descripion'),
                  ),

                if (hint2)
                  Container(
                      width: 500,
                      color: c2,
                      padding: EdgeInsets.all(5),
                      child: SizedBox(
                          width: 500,
                          child: Text(
                              style: TextStyle(
                                fontSize: 15,
                                color: c1,
                                fontFamily: "Noto",
                              ),
                              arvattava[0].desc))),

                if (guesses.isNotEmpty)
                  Column(
                    children: [
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildSizedBoxWithText("Skin", 100),
                          _buildSizedBoxWithText("Side", 100),
                          _buildSizedBoxWithText("Type", 100),
                          _buildSizedBoxWithText("Weapon", 100),
                          _buildSizedBoxWithText("Rarity", 100),
                          _buildSizedBoxWithText("Case", 100),
                          _buildSizedBoxWithText("Released", 100),
                        ],
                      ),
                      for (Skin guess in guesses)
                        SizedBox(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              Box(guess.image, arvattava[0].image), //SKIN
                              Box(guess.side, arvattava[0].side), //SIDE
                              Box(guess.category,
                                  arvattava[0].category), //GUN TYPE
                              Box(guess.gun, arvattava[0].gun), //WEAPON
                              Box(guess.rarity, arvattava[0].rarity,
                                  vari: guess.rarityColor), //RARITY
                              Box(guess.crateImage,
                                  arvattava[0].crateImage), //CASE
                              BoxCrate(guess.crate, arvattava[0].crate,
                                  allCases), //RELEASED  arvattava[0].crate
                            ],
                          ),
                        ),
                    ],
                  ),
              ],
            )),
          ));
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
          fontSize: 16,
          color: c1,
        ),
        textAlign: TextAlign.center,
      ),
    ),
  );
}
