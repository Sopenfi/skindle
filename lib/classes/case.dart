bool containsYear(String input) {
  RegExp regex = RegExp(r'\d{4}');
  return regex.hasMatch(input);
}

int getYear(String input) {
  RegExp regex = RegExp(r'\d{4}');
  Iterable<Match> matches = regex.allMatches(input);

  List<String> results = [];
  for (Match match in matches) {
    results.add(match.group(0)!);
  }

  if (results.isNotEmpty) {
    // Concatenate the first occurrence of four consecutive integers
    String concatenatedString = results.first;
    return int.parse(concatenatedString);
  } else {
    // Return a default value if no match is found
    return 0;
  }
}

class Case {
  final String name;
  final int year;

  Case({
    required this.name,
    required this.year,
  });

  factory Case.fromJson(Map<String, dynamic> json) {
    String date = json['first_sale_date'] ?? 'no year';
    int extractedYear = 0;
    String name1 = json['name'] ?? 'empty';
    if (date != 'no year') {
      // Check if the date format is "yyyy/MM/dd"
      if (date.contains('/')) {
        extractedYear = int.parse(date.split('/')[0]);
      } else if (date.contains('-')) {
        // Check if the date format is "yyyy-MM-dd"
        extractedYear = int.parse(date.split('-')[0]);
      }
    } else if (containsYear(name1)) {
      extractedYear = getYear(name1);
    }
    return Case(
      name: json['name'] ?? 'empty',
      year: extractedYear,
    );
  }
}
