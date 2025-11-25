import 'package:flutter/material.dart';

class PageControlScreen extends StatefulWidget {
  const PageControlScreen({super.key});

  @override
  State<PageControlScreen> createState() => _PageControlScreenState();
}

class _PageControlScreenState extends State<PageControlScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _pages = [
    {
      'title': 'Welcome to the Kingdom',
      'subtitle': 'Explore the beauty of our land',
      'image': 'https://cdn-icons-png.flaticon.com/512/744/744469.png',
    },
    {
      'title': 'Royal Technology',
      'subtitle': 'Innovation and intelligence unite',
      'image': 'https://cdn-icons-png.flaticon.com/512/4149/4149670.png',
    },
    {
      'title': 'The Prince’s Creation',
      'subtitle': 'A Page Control made for everyone',
      'image': 'https://cdn-icons-png.flaticon.com/512/4210/4210903.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: _pages.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final page = _pages[index];
                final bool isActive = index == _currentPage;

                return AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  margin: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 40,
                  ),
                  decoration: BoxDecoration(
                    color: isActive ? Colors.purple[50] : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ColorFiltered(
                        colorFilter: ColorFilter.mode(
                          isActive ? Colors.purple : Colors.grey,
                          BlendMode.srcIn,
                        ),
                        child: Image.network(page['image']!, height: 120),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        page['title']!,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: isActive ? Colors.purple : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        page['subtitle']!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              _pages.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.all(4),
                width: _currentPage == index ? 16 : 8,
                height: 8,
                decoration: BoxDecoration(
                  color: _currentPage == index ? Colors.purple : Colors.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
