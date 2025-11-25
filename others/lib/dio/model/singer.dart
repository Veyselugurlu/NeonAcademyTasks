class Singer {
  final String stageName;
  final String genre;
  final String location;
  final String profilePicture;

  Singer({
    required this.stageName,
    required this.genre,
    required this.location,
    required this.profilePicture,
  });

  factory Singer.fromJson(Map<String, dynamic> json) {
    final name = json['name'];
    final location = json['location'];

    return Singer(
      stageName: '${name['first']} ${name['last']}',
      genre: json['gender'] == 'male' ? 'Rock' : 'Pop',
      location: '${location['city']}, ${location['country']}',
      profilePicture: json['picture']['medium'],
    );
  }
}
