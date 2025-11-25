import 'package:container/view/passenger_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:container/model/passengers.dart';

class SearchBarPage extends StatefulWidget {
  const SearchBarPage({super.key});

  @override
  State<SearchBarPage> createState() => _SearchBarPageState();
}

class _SearchBarPageState extends State<SearchBarPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _searchType = 'Ad';

  final List<Passenger> passengers = [
    Passenger(
      name: "Ahmet",
      surname: "Kaya",
      team: "Flutter",
      age: 25,
      hometown: "İstanbul",
      mail: "ahmet@ship.com",
    ),
    Passenger(
      name: "Ayşe",
      surname: "Yılmaz",
      team: "iOS",
      age: 27,
      hometown: "İzmir",
      mail: "ayse@ship.com",
    ),
    Passenger(
      name: "Mehmet",
      surname: "Demir",
      team: "Android",
      age: 23,
      hometown: "Ankara",
      mail: "mehmet@ship.com",
    ),
    Passenger(
      name: "Elif",
      surname: "Arslan",
      team: "Design",
      age: 22,
      hometown: "Bursa",
      mail: "elif@ship.com",
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Passenger> filteredPassengers = passengers.where((p) {
      if (_searchQuery.isEmpty) return true;
      if (_searchType == 'Ad') {
        return p.name.toLowerCase().contains(_searchQuery.toLowerCase());
      } else {
        return p.surname.toLowerCase().contains(_searchQuery.toLowerCase());
      }
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Search Bar")),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: "Ara...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'Ad', label: Text("Ad")),
                ButtonSegment(value: 'Soyad', label: Text("Soyad")),
              ],
              selected: {_searchType},
              onSelectionChanged: (newSelection) {
                setState(() {
                  _searchType = newSelection.first;
                });
              },
            ),
          ),

          const SizedBox(height: 20),

          // DataTable
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text("Ad")),
                    DataColumn(label: Text("Soyad")),
                    DataColumn(label: Text("Takım")),
                    DataColumn(label: Text("Yaş")),
                    DataColumn(label: Text("Şehir")),
                  ],
                  rows: filteredPassengers
                      .map(
                        (p) => DataRow(
                          cells: [
                            DataCell(
                              Text(p.name),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        PassengerDetailPage(passenger: p),
                                  ),
                                );
                              },
                            ),
                            DataCell(Text(p.surname)),
                            DataCell(Text(p.team)),
                            DataCell(Text(p.age.toString())),
                            DataCell(Text(p.hometown)),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
