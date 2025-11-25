import 'package:flutter/material.dart';
import 'package:others/object_box/data/models/coral_fragment.dart';
import 'package:others/object_box/data/repositories/fragment_repo.dart';
import 'package:provider/provider.dart';

class FragmentListScreen extends StatefulWidget {
  const FragmentListScreen({super.key});

  @override
  State<FragmentListScreen> createState() => _FragmentListScreenState();
}

class _FragmentListScreenState extends State<FragmentListScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<CoralFragment> _fragments = [];
  late FragmentRepository _repository;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _repository = Provider.of<FragmentRepository>(context);
    _loadFragments();
  }

  Future<void> _loadFragments() async {
    final fragments = _repository.getAllFragments();
    setState(() {
      _fragments = fragments;
    });
  }

  Future<void> _search() async {
    final fragments = _repository.searchFragments(_searchController.text);
    setState(() {
      _fragments = fragments;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mercan Hafıza Parçaları')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Başlık, Tür veya Detay Ara...',
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: _search,
                ),
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (_) => _search(),
              onChanged: (_) {},
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _fragments.length,
              itemBuilder: (context, index) {
                final fragment = _fragments[index];
                return ListTile(
                  title: Text(fragment.title),
                  subtitle: Text(
                    'Tür: ${fragment.species} | Tarih: ${fragment.creationDate.year}',
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () async {
                      _repository.deleteFragment(fragment.id);
                      await _loadFragments();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          _repository.saveFragment(
            CoralFragment(
              title: 'Atlantis Miti Kaydı ${DateTime.now().second}',
              species: 'Archivedia',
              creationDate: DateTime.now(),
              keyDetails: 'Antik su altı teknolojisi hakkında.',
              isAncient: true,
            ),
          );
          await _loadFragments();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
