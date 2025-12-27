class AmiiboModel {
  final String head;
  final String tail;
  final String name;
  final String gameSeries;
  final String character;
  final String type;
  final String amiiboSeries;
  final String image;
  final ReleaseDate? release;

  AmiiboModel({
    required this.head,
    required this.tail,
    required this.name,
    required this.gameSeries,
    required this.character,
    required this.type,
    required this.amiiboSeries,
    required this.image,
    this.release,
  });

  // Factory constructor untuk parsing dari JSON API
  factory AmiiboModel.fromJson(Map<String, dynamic> json) {
    return AmiiboModel(
      head: json['head'] ?? '',
      tail: json['tail'] ?? '',
      name: json['name'] ?? '',
      gameSeries: json['gameSeries'] ?? '',
      character: json['character'] ?? '',
      type: json['type'] ?? '',
      amiiboSeries: json['amiiboSeries'] ?? '',
      image: json['image'] ?? '',
      release: json['release'] != null ? ReleaseDate.fromJson(json['release']) : null,
    );
  }

  // Convert ke Map untuk SQLite
  Map<String, dynamic> toMap() {
    return {
      'head': head,
      'tail': tail,
      'name': name,
      'gameSeries': gameSeries,
      'character': character,
      'type': type,
      'amiiboSeries': amiiboSeries,
      'image': image,
      'releaseAu': release?.au,
      'releaseEu': release?.eu,
      'releaseJp': release?.jp,
      'releaseNa': release?.na,
    };
  }

  // Factory constructor untuk parsing dari SQLite
  factory AmiiboModel.fromMap(Map<String, dynamic> map) {
    return AmiiboModel(
      head: map['head'] ?? '',
      tail: map['tail'] ?? '',
      name: map['name'] ?? '',
      gameSeries: map['gameSeries'] ?? '',
      character: map['character'] ?? '',
      type: map['type'] ?? '',
      amiiboSeries: map['amiiboSeries'] ?? '',
      image: map['image'] ?? '',
      release: ReleaseDate(
        au: map['releaseAu'],
        eu: map['releaseEu'],
        jp: map['releaseJp'],
        na: map['releaseNa'],
      ),
    );
  }

  // Unique identifier untuk amiibo
  String get id => '$head$tail';
}

class ReleaseDate {
  final String? au;
  final String? eu;
  final String? jp;
  final String? na;

  ReleaseDate({
    this.au,
    this.eu,
    this.jp,
    this.na,
  });

  factory ReleaseDate.fromJson(Map<String, dynamic> json) {
    return ReleaseDate(
      au: json['au'],
      eu: json['eu'],
      jp: json['jp'],
      na: json['na'],
    );
  }
}
