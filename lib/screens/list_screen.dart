import 'package:flutter/material.dart';

import '../models/person.dart';
import '../storage/person_storage.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  late Future<List<Person>> _future;

  @override
  void initState() {
    super.initState();
    _future = PersonStorage().loadPersons();
  }

  Future<void> _refresh() async {
    setState(() {
      _future = PersonStorage().loadPersons();
    });
  }

  DataRow _buildRow(Person p) {
    String formatted = '${p.birthDate.day.toString().padLeft(2, '0')}.${p.birthDate.month.toString().padLeft(2, '0')}.${p.birthDate.year}';
    return DataRow(cells: <DataCell>[
      DataCell(Text(p.lastName)),
      DataCell(Text(p.firstName)),
      DataCell(Text(formatted)),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Gespeicherte Personen')),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: FutureBuilder<List<Person>>(
          future: _future,
          builder: (BuildContext context, AsyncSnapshot<List<Person>> snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(child: Text('Fehler: ${snapshot.error}'));
            }
            final List<Person> persons = snapshot.data ?? <Person>[];
            if (persons.isEmpty) {
              return const Center(child: Text('Keine Einträge. Zum Hinzufügen auf \'Neue Person\' gehen.'));
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: DataTable(
                columns: const <DataColumn>[
                  DataColumn(label: Text('Name')),
                  DataColumn(label: Text('Vorname')),
                  DataColumn(label: Text('Geburtsdatum')),
                ],
                rows: persons.map(_buildRow).toList(),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _refresh,
        tooltip: 'Aktualisieren',
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
