import 'package:container/model/passengers.dart';
import 'package:container/view/passenger_detail_page.dart';
import 'package:flutter/material.dart';

class DataTablePage extends StatelessWidget {
  const DataTablePage({super.key});

  @override
  Widget build(BuildContext context) {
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

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: Text("Titanic"),
      ),
      body: Column(
        children: [
          DataTable(
            columns: const [
              DataColumn(label: Text("Ad")),
              DataColumn(label: Text("Soyad")),
              DataColumn(label: Text("Ekip")),
              DataColumn(label: Text("Yaş")),
            ],
            rows: passengers.map((p) {
              return DataRow(
                cells: [
                  DataCell(Text(p.name)),
                  DataCell(Text(p.surname)),
                  DataCell(Text(p.team)),
                  DataCell(Text(p.age.toString())),
                ],
                onSelectChanged: (selected) {
                  if (selected == true) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PassengerDetailPage(passenger: p),
                      ),
                    );
                  }
                },
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
