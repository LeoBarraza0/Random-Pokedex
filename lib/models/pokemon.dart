class Pokemon {
  final int id;
  final String name;
  final String imageUrl;
  final List<String> types;
  final int height;
  final int weight;

  Pokemon({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.types,
    required this.height,
    required this.weight,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    // Extraer los tipos del JSON
    List<String> extractedTypes = [];
    if (json['types'] != null) {
      for (var typeData in json['types']) {
        extractedTypes.add(typeData['type']['name']);
      }
    }

    return Pokemon(
      id: json['id'],
      name: json['name'],
      // Utilizamos la imagen oficial oficial (artwork)
      imageUrl: json['sprites']['other']['official-artwork']['front_default'] ?? '',
      types: extractedTypes,
      height: json['height'],
      weight: json['weight'],
    );
  }
}
