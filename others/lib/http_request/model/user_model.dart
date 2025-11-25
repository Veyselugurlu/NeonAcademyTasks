class ConnectUser {
  final String name;
  final String email;
  final String pictureUrl;
  final String location;
  final DateTime registrationDate;

  ConnectUser({
    required this.name,
    required this.email,
    required this.pictureUrl,
    required this.location,
    required this.registrationDate,
  });

  // JSON verisini User nesnesine dönüştüren factory metot
  factory ConnectUser.fromJson(Map<String, dynamic> json) {
    return ConnectUser(
      name: '${json['name']['first']} ${json['name']['last']}',
      email: json['email'],
      pictureUrl: json['picture']['large'],
      location: '${json['location']['city']}, ${json['location']['country']}',
      registrationDate: DateTime.parse(json['registered']['date']),
    );
  }
}
