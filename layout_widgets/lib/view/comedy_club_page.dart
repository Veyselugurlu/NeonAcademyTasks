import 'package:flutter/material.dart';

class ComedyClubPage extends StatelessWidget {
  const ComedyClubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: _buildAppbar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Kulüp karşılama metni
            _welcome_message(),
            const SizedBox(height: 10),

            // Kulüp fotoğrafı
            _clupImages(),
            const SizedBox(height: 25),

            // Yaklaşan Gösteriler Başlığı
            _upcomingTitle(),
            const SizedBox(height: 10),

            // Yaklaşan Gösteriler (Container + Image + Text)
            _upcomingShows(),
            const SizedBox(height: 15),

            // İkinci gösteri
            _secondUpcomingShow(),

            const SizedBox(height: 25),

            // Geçmiş Etkinlikle
            _pastEvents(),
            const SizedBox(height: 10),

            // Galeri bölümü
            _gallerySection(),

            const SizedBox(height: 25),

            // Bilet Butonu
            _buttonTicket(),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppbar() {
    return AppBar(
      backgroundColor: Colors.blueGrey,
      title: const Text(
        'NEON Comedy Club',
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      centerTitle: true,
    );
  }

  ElevatedButton _buttonTicket() {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.event_available, color: Colors.white),
      label: const Text("Buy Tickets", style: TextStyle(color: Colors.white)),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blueGrey,
        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Row _gallerySection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Image.asset(
            'assets/newyork.jpg',
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Image.asset(
            'assets/paris.jpg',
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
        ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Image.asset(
            'assets/tokyo.jpg',
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }

  Align _pastEvents() {
    return const Align(
      alignment: Alignment.centerLeft,
      child: Text(
        "Past Events Gallery",
        style: TextStyle(
          fontSize: 20,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
        ),
      ),
    );
  }

  Container _secondUpcomingShow() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/tokyo.jpg',
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Comedy Roast Battle",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text("📅 Date: 15th Nov 2050"),
                Text("🎟️ Tickets: \$30"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Container _upcomingShows() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset(
              'assets/paris.jpg',
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Stand-Up Night: Laugh Till You Drop",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text("📅 Date: 10th Nov 2050"),
                Text("🎟️ Tickets: \$25"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Align _upcomingTitle() {
    return const Align(
      alignment: Alignment.centerLeft,
      child: Text(
        " Upcoming Shows",
        style: TextStyle(
          fontSize: 20,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold,
          color: Colors.blueGrey,
        ),
      ),
    );
  }

  ClipRRect _clupImages() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image.asset(
        'assets/paris.jpg',
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  Text _welcome_message() {
    return const Text(
      "Welcome to the Comedy Club!",
      style: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.brown,
      ),
    );
  }
}
