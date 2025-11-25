import 'package:flutter/material.dart';

class ContainerPage extends StatelessWidget {
  ContainerPage({super.key});

  final List<Map<String, String>> images = [
    {"title": "Mountains", "url": "https://picsum.photos/id/1018/200/200"},
    {"title": "City", "url": "https://picsum.photos/id/1015/200/200"},
    {"title": "Beach", "url": "https://picsum.photos/id/1016/200/200"},
    {"title": "Forest", "url": "https://picsum.photos/id/1011/200/200"},
    {"title": "Beach", "url": "https://picsum.photos/id/1016/200/200"},
    {"title": "Forest", "url": "https://picsum.photos/id/1011/200/200"},
    {"title": "City", "url": "https://picsum.photos/id/1015/200/200"},
    {"title": "Beach", "url": "https://picsum.photos/id/1016/200/200"},
    {"title": "Forest", "url": "https://picsum.photos/id/1011/200/200"},
    {"title": "Beach", "url": "https://picsum.photos/id/1016/200/200"},
    {"title": "Forest", "url": "https://picsum.photos/id/1011/200/200"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Awesome Gallery")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: images.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final image = images[index];
            return GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Clicked on ${image['title']}"),
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              child: imageContainer(image),
            );
          },
        ),
      ),
    );
  }

  Container imageContainer(Map<String, String> image) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
          image: NetworkImage(image['url']!),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(2, 2)),
        ],
      ),
      alignment: Alignment.bottomCenter,
      child: subtitleContainer(image),
    );
  }

  Container subtitleContainer(Map<String, String> image) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
      child: Text(
        image['title']!,
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
