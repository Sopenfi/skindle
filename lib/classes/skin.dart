class Skin {
  final String name;
  final String id;
  final String gun;
  final String category;
  final String crate;
  final String side;
  final String image;
  final String crateImage;
  final String rarity;
  final String rarityColor;
  final String desc;
  final String clue;

  Skin({
    required this.name,
    required this.id,
    required this.gun,
    required this.category,
    required this.crate,
    required this.side,
    required this.image,
    required this.crateImage,
    required this.rarity,
    required this.rarityColor,
    required this.desc,
    required this.clue,
  });

  factory Skin.fromJson(Map<String, dynamic> json) {
    var crates = json['crates'] as List<dynamic>?;
    var collections = json['collections'] as List<dynamic>?;

    String firstCrate = (crates != null &&
            crates.isNotEmpty &&
            !crates[0]['name'].toString().toLowerCase().contains("souvenir"))
        ? crates[0]['name'] ?? 'not found'
        : (collections != null && collections.isNotEmpty)
            ? collections[0]['name'] ?? 'not found'
            : 'not found';

    String firstCrateImg = (crates != null &&
            crates.isNotEmpty &&
            !crates[0]['name'].toString().toLowerCase().contains("souvenir"))
        ? crates[0]['image'] ?? 'not found'
        : (collections != null && collections.isNotEmpty)
            ? collections[0]['image'] ?? 'not found'
            : 'not found';

    String extractFlavorTextl(String html) {
      RegExp regex = RegExp('<i>(.*?)</i>');
      RegExpMatch? match = regex.firstMatch(html);
      if (match != null) {
        return match.group(1) ?? '';
      } else {
        return 'No flavor text provided for the skin :('; // Return empty string if no match found
      }
    }

    return Skin(
      //crate: firstCrateName,

      desc: json['description'], // Extract text from HTML
      clue: extractFlavorTextl(json['description']),
      name: json['name'],
      id: json['id'],
      gun: json['weapon']['name'],
      category: json['category'] != null
          ? json['category']['name'] ?? 'not found'
          : 'saatana',

      crate: firstCrate,
      crateImage: firstCrateImg,

      //
      //release: firstCrate

      side: json['team']['name'],
      image: json['image'],
      //crateImage: json['crates'][0]['image'],
      rarity: json['rarity']['name'],
      rarityColor: json['rarity']['color'],
    );
  }
}
