class Asgardian {
  final int? id;
  final String name;
  final String surname;
  final int age;
  final String email;

  Asgardian({
    this.id,
    required this.name,
    required this.surname,
    required this.age,
    required this.email,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'surname': surname,
      'age': age,
      'email': email,
    };
  }

  factory Asgardian.fromMap(Map<String, dynamic> map) {
    return Asgardian(
      id: map['id'] as int?,
      name: map['name'] as String,
      surname: map['surname'] as String,
      age: map['age'] as int,
      email: map['email'] as String,
    );
  }
}
