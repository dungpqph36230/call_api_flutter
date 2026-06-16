class Photo {
  final String albumId;
  final String id;
  final String title;
  final String thumbnailUrl;

  Photo({
    required this.albumId,
    required this.id,
    required this.title,
    required this.thumbnailUrl,
  });

  factory Photo.fromJson(Map<String, dynamic> json) {
    return Photo(
      id: json['id'],
      title: json['author'],
      albumId: json['author'],
      thumbnailUrl: json['download_url'],
    );
  }
}