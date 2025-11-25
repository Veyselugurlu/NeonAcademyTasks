import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class APickerChallenge extends StatefulWidget {
  const APickerChallenge({super.key});

  @override
  State<APickerChallenge> createState() => _APickerChallengeState();
}

class _APickerChallengeState extends State<APickerChallenge> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  File? _selectedImage;
  String _username = "Developer";
  DateTime? _birthDate;
  String _fontFamily = "Roboto";
  Color _bgColor = Colors.white;
  int get _age {
    if (_birthDate == null) return 0;
    return DateTime.now().year - _birthDate!.year;
  }

  void _nextPage() {
    if (_currentPage < 4) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,

      appBar: AppBar(centerTitle: true, title: Text("A Picker Challenge")),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: [
                _buildProfilePage(),
                _buildImagePickerPage(),
                _buildFontPickerPage(),
                _buildDatePickerPage(),
                _buildColorPickerPage(),
              ],
            ),
          ),
          _buildDots(),

          Padding(
            padding: const EdgeInsets.all(12),
            child: ElevatedButton(
              onPressed: _nextPage,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 12,
                ),
              ),
              child: Text(_currentPage == 4 ? "Tamamla" : "Devam Et"),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfilePage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 60,
            backgroundImage: _selectedImage != null
                ? FileImage(_selectedImage!)
                : AssetImage('assets/images/reddragon.jpg') as ImageProvider,
          ),
          const SizedBox(height: 15),
          Text(
            _username,
            style: TextStyle(
              fontFamily: _fontFamily,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            _age > 0 ? "Yaş: $_age" : "Yaş seçilmedi",
            style: TextStyle(fontFamily: _fontFamily, fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildImagePickerPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Foto Seç", style: TextStyle(fontSize: 16)),
          SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: () async {
              final picker = ImagePicker();
              final picked = await picker.pickImage(
                source: ImageSource.gallery,
              );
            },
            icon: const Icon(Icons.photo),
            label: const Text("Galeriden Seç"),
          ),
        ],
      ),
    );
  }

  Widget _buildFontPickerPage() {
    final fonts = ["Roboto", "Lato", "Pacifico", "Oswald", "Dancing Script"];
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Font Seç:", style: TextStyle(fontSize: 20)),
          SizedBox(height: 10),
          for (final font in fonts)
            Padding(
              padding: EdgeInsets.all(4),
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _fontFamily = font;
                  });
                },
                child: Text(
                  "Örnek YAZI ",
                  style: GoogleFonts.getFont(font, fontSize: 18),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDatePickerPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Yaşını seç:", style: TextStyle(fontSize: 20)),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: () async {
              final now = DateTime.now();
              final picked = await showDatePicker(
                context: context,
                firstDate: DateTime(1900),
                lastDate: now,
                initialDate: DateTime(now.year - 18),
              );
              if (picked != null) setState(() => _birthDate = picked);
            },
            icon: const Icon(Icons.cake),
            label: const Text("Doğum Tarihi Seç"),
          ),
        ],
      ),
    );
  }

  Widget _buildColorPickerPage() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Arka plan rengini Seç:", style: TextStyle(fontSize: 20)),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text("Renk seç "),
                  content: SingleChildScrollView(
                    child: BlockPicker(
                      pickerColor: _bgColor,
                      onColorChanged: (color) => setState(() {
                        _bgColor = color;
                      }),
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("kapat"),
                    ),
                  ],
                ),
              );
            },
            child: Text("RENK PALETİNİ AÇ"),
          ),
        ],
      ),
    );
  }

  Widget _buildDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        5,
        (index) => AnimatedContainer(
          duration: Duration(milliseconds: 250),
          margin: EdgeInsets.all(4),
          width: _currentPage == index ? 16 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == index ? Colors.amber : Colors.blueAccent,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
