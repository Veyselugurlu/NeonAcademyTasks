import 'package:container/view/detail_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class GridViewPage extends StatefulWidget {
  const GridViewPage({super.key});

  @override
  State<GridViewPage> createState() => _GridViewPageState();
}

class _GridViewPageState extends State<GridViewPage> {
  final List<Map<String, dynamic>> apps = [
    {
      "name": "Ocean Quest",
      "category": "Adventure",
      "icon": Icons.water,
      "releaseDate": "2023-05-12",
      "storeURL": "https://play.google.com/store",
      "isSelected": false,
    },
    {
      "name": "Sea Melody",
      "category": "Music",
      "icon": Icons.music_note,
      "releaseDate": "2024-01-08",
      "storeURL": "https://appstore.com",
      "isSelected": false,
    },
    {
      "name": "Coral Paint",
      "category": "Art",
      "icon": Icons.brush,
      "releaseDate": "2022-12-10",
      "storeURL": "https://play.google.com/store",
      "isSelected": true,
    },
    {
      "name": "WaveFit",
      "category": "Health",
      "icon": Icons.fitness_center,
      "releaseDate": "2024-09-01",
      "storeURL": "https://appstore.com",
      "isSelected": true,
    },
  ];
  double sizeForItem = 0.8;

  Future<void> _refreshList() async {
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      apps.shuffle();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Grid view"),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                sizeForItem = sizeForItem == 0.9 ? 1.1 : 0.9;
              });
            },
            icon: Icon(Icons.aspect_ratio),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refreshList,
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                shrinkWrap: true,
                physics: ClampingScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: sizeForItem,
                ),
                itemCount: apps.length,
                itemBuilder: (context, index) {
                  final app = apps[index];
                  return Transform.scale(
                    scale: sizeForItem,
                    child: CupertinoContextMenu(
                      actions: [
                        CupertinoContextMenuAction(
                          child: Text("paylaş"),
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("Paylaşım linki kopyalandı!"),
                              ),
                            );
                          },
                        ),
                      ],
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailPage(app: app),
                            ),
                          );
                        },
                        onLongPress: () async {
                          await Clipboard.setData(
                            ClipboardData(text: app["storeURL"].toString()),
                          );
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "${app['name']} paylaşım linki kopyalandı! ✅",
                                ),
                                behavior: SnackBarBehavior.floating,
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }

                          setState(() {
                            app["isSelected"] = !app["isSelected"];
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: app["isSelected"]
                                ? Colors.blue
                                : Colors.amber,
                            borderRadius: BorderRadius.circular(11),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black,
                                offset: const Offset(3, 3),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                app["icon"],
                                size: 50,
                                color: const Color.fromARGB(255, 0, 0, 0),
                              ),
                              SizedBox(height: 5),
                              Text(
                                app["name"],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                app["category"],
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
