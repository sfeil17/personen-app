import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/person.dart';

class PersonStorage {
  static const String _key = 'persons_v1';

  Future<List<Person>> loadPersons() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? raw = prefs.getString(_key);
    if (raw == null || raw.isEmpty) {
      return <Person>[];
    }
    try {
      final List<dynamic> decoded = json.decode(raw) as List<dynamic>;
      return decoded
          .whereType<Map<String, dynamic>>()
          .map<Person>((Map<String, dynamic> m) => Person.fromMap(m))
          .toList(growable: false);
    } catch (_) {
      return <Person>[];
    }
  }

  Future<void> savePersons(List<Person> persons) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(persons.map((p) => p.toMap()).toList());
    await prefs.setString(_key, encoded);
  }

  Future<void> addPerson(Person person) async {
    final List<Person> all = await loadPersons();
    final List<Person> updated = <Person>[...all, person];
    await savePersons(updated);
  }
}
