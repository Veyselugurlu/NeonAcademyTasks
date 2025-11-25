import 'package:flutter/material.dart';

class TabbarPage extends StatefulWidget {
  const TabbarPage({super.key});

  @override
  State<TabbarPage> createState() => _TabbarPageState();
}

class _TabbarPageState extends State<TabbarPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Tabbar Hulk Page"),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.blue,
          indicatorColor: Colors.blue,
          tabs: const [
            Tab(icon: Icon(Icons.home), text: "Anasayfa"),
            Tab(icon: Icon(Icons.favorite), text: "Favoriler"),
            Tab(icon: Icon(Icons.person), text: "Profil"),
            Tab(icon: Icon(Icons.settings), text: "Ayarlar"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Center(child: Text("Anasayfa içeriği")),
          Center(child: Text("Favoriler içeriği")),
          Center(child: Text("Profil içeriği")),
          Center(child: Text("Ayarlar içeriği")),
        ],
      ),
    );
  }
}
