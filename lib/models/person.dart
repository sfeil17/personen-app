import 'dart:convert';

class Person {
  final String lastName;
  final String firstName;
  final DateTime birthDate;

  const Person({
    required this.lastName,
    required this.firstName,
    required this.birthDate,
  });

  Person copyWith({
    String? lastName,
    String? firstName,
    DateTime? birthDate,
  }) {
    return Person(
      lastName: lastName ?? this.lastName,
      firstName: firstName ?? this.firstName,
      birthDate: birthDate ?? this.birthDate,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastName': lastName,
      'firstName': firstName,
      'birthDate': birthDate.toIso8601String(),
    };
  }

  factory Person.fromMap(Map<String, dynamic> map) {
    return Person(
      lastName: map['lastName'] as String? ?? '',
      firstName: map['firstName'] as String? ?? '',
      birthDate: DateTime.parse(map['birthDate'] as String),
    );
  }

  String toJson() => json.encode(toMap());

  factory Person.fromJson(String source) => Person.fromMap(json.decode(source) as Map<String, dynamic>);
}
