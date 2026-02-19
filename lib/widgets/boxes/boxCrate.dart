import 'package:flutter/material.dart';
import 'package:ionicons/ionicons.dart';
import 'package:skindle/classes/case.dart';

const Color c1 = Color(0xFFE38617);
const Color c2 = Color(0xFF1E202F);
const Color red = Color(0xFFdd081d);
const Color green = Color(0xFF00c248);

IoniconsData getIcon(int data, int right) {
  if (data > right) {
    return Ionicons.caret_down;
  } else {
    return Ionicons.caret_up;
  }
}

Map<String, int> manualCheck = {
  "The 2018 Inferno Collection": 2018,
  "The 2018 Nuke Collection": 2018,
  "The Bank Collection": 2014,
  "The Dust 2 Collection": 2013,
  "The Italy Collection": 2013,
  "The Lake Collection": 2013,
  "The Safehouse Collection": 2013,
  "The Train Collection": 2013,
  "Limited Edition Item": 2024,
  "The Graphic Design Collection": 2024,
  "The Overpass 2024 Collection": 2024,
  "The Sport & Field Collection": 2024,
  "The 2021 Dust 2 Collection": 2021,
  "The 2021 Mirage Collection": 2021,
  "The 2021 Train Collection": 2021,
  "The 2021 Vertigo Collection": 2021,
  "The Ancient Collection": 2020,
  "The Control Collection": 2020,
  "The Havoc Collection": 2020,
  "The Canals Collection": 2019,
  "The Norse Collection": 2019,
  "The St. Marc Collection": 2019,
  "The Cache Collection": 2014,
  "The Chop Shop Collection": 2015,
  "The Cobblestone Collection": 2014,
  "The Gods and Monsters Collection": 2015,
  "The Overpass Collection": 2014,
  "The Rising Sun Collection": 2015,
  "The Alpha Collection": 2013,
  "The Blacksite Collection": 2018,
  "The Dust Collection": 2013,
  "The Inferno Collection": 2013,
  "The Office Collection": 2013,
  "The Militia Collection": 2013,
  "The Baggage Collection": 2014,
  "The Aztec Collection": 2013,
  "The Anubis Collection": 2023,
  "The Assault Collection": 2013,
  "The Nuke Collection": 2013,
  "The Vertigo Collection": 2013,
};

int getYear(String crate, List<Case> cases) {
  // Search for the Case with a matching name
  if (manualCheck.containsKey(crate)) {
    return manualCheck[crate]!; // Return the associated year
  } else {
    Case matchingCase = cases.firstWhere(
      (currentCase) => currentCase.name == crate,
      orElse: () =>
          Case(name: 'empty', year: 0), // Provide a default Case if not found
    );

    // Return the year of the matching Case
    return matchingCase.year;
  }
}

class BoxCrate extends StatelessWidget {
  final String crate;
  final String right;
  final List<Case> cases;

  const BoxCrate(this.crate, this.right, this.cases, {super.key});

  @override
  Widget build(BuildContext context) {
    //OIKEIN
    int guessYear = getYear(crate, cases);
    int rightYear = getYear(right, cases);
    if (guessYear == rightYear) {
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
                    guessYear.toString(),
                    style: const TextStyle(
                      fontFamily: 'Noto',
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ))
              ],
            )),
      );
      //VÄÄRIN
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
                getIcon(guessYear, rightYear),
                size: 50,
              ),
              Text(
                guessYear.toString(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Noto',
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ],
          ),
        ),
      );
    }
  }
}
