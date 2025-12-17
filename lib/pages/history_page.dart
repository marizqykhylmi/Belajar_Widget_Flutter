import 'package:flutter/material.dart';
import 'package:widget_dasar/pages/profile_page.dart';
import 'anime_page.dart';
import 'genre_page.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  int currentIndex = 2;

  // 🔖 DUMMY HISTORY DATA
  final List<Map<String, String>> historyAnime = [
    {
      'title': 'Attack on Titan',
      'image':
          'https://cdn.myanimelist.net/images/anime/10/47347.jpg',
    },
    {
      'title': 'Jujutsu Kaisen',
      'image':
          'https://cdn.myanimelist.net/images/anime/1171/109222.jpg',
    },
    {
      'title': 'Demon Slayer',
      'image':
          'https://cdn.myanimelist.net/images/anime/1286/99889.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFF0E0E0E),

      // 🧠 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title:  Text(
          'History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      // 📜 BODY
      body: historyAnime.isEmpty
          ? _emptyHistory()
          : ListView.builder(
              padding:  EdgeInsets.all(12),
              itemCount: historyAnime.length,
              itemBuilder: (context, index) {
                final anime = historyAnime[index];

                return Container(
                  margin:  EdgeInsets.only(bottom: 12),
                  padding:  EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color:  Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(
                          anime['image']!,
                          width: 80,
                          height: 110,
                          fit: BoxFit.cover,
                        ),
                      ),
                       SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          anime['title']!,
                          style:  TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                       Icon(
                        Icons.play_circle_outline,
                        color: Colors.white70,
                        size: 30,
                      ),
                    ],
                  ),
                );
              },
            ),

      // ⬇️ BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor:  Color(0xFF1A1A1A),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey,
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          if (index == currentIndex) return;

          switch (index) {
            case 0:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) =>  AnimePage()),
              );
              break;
            case 1:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) =>  GenrePage()),
              );
              break;
            case 3:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) =>  ProfilePage()),
              );
              break;
          }
        },
        items:  [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.category_rounded), label: 'Genre'),
          BottomNavigationBarItem(
              icon: Icon(Icons.history_rounded), label: 'History'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }

  // 💤 EMPTY STATE
  Widget _emptyHistory() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children:  [
          Icon(Icons.history, size: 80, color: Colors.grey),
          SizedBox(height: 12),
          Text(
            'Belum ada history anime',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
