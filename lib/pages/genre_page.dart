import 'package:flutter/material.dart';
import 'package:widget_dasar/services/anime_service.dart';
import 'anime_page.dart';
import 'history_page.dart';
import 'profile_page.dart';

class GenrePage extends StatefulWidget {
  const GenrePage({super.key});

  @override
  State<GenrePage> createState() => _GenrePageState();
}

class _GenrePageState extends State<GenrePage> {
  final animeService = AnimeService();
  late Future<List<dynamic>> genres;

  int currentIndex = 1;

  @override
  void initState() {
    super.initState();
    genres = animeService.getAnimeGenres();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color(0xFF0E0E0E),

      // 🧠 APP BAR
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title:  Text(
          'Genre',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // 📦 BODY
      body: FutureBuilder<List<dynamic>>(
        future: genres,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return  Center(
              child: CircularProgressIndicator(),
            );
          }

          final genreList = snapshot.data!;

          return GridView.builder(
            padding:  EdgeInsets.all(12),
            gridDelegate:
                 SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 2.8,
            ),
            itemCount: genreList.length,
            itemBuilder: (context, index) {
              final genre = genreList[index];

              return GestureDetector(
                onTap: () {
                  // TODO: buka anime berdasarkan genre
                },
                child: Container(
                  decoration: BoxDecoration(
                    color:  Color(0xFF1A1A1A),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding:  EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        genre['name'],
                        style:  TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                       Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.grey,
                        size: 16,
                      ),
                    ],
                  ),
                ),
              );
            },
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
            case 2:
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) =>  HistoryPage()),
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
}
