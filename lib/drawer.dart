import 'package:flutter/material.dart';
import 'package:widget_dasar/belajar_listview.dart';

class DrawerPage extends StatelessWidget {
  const DrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        titleSpacing: 0,
        title: Row(
          children: [
            SizedBox(width: 12),
            Icon(Icons.menu_book_outlined, color: Color(0xFF02398c), size: 28),
            SizedBox(width: 8),
            Text(
              "Arizqy Khylmi",
              style: TextStyle(
                color: Colors.grey[800],
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Container(
              margin: const EdgeInsets.only(right: 12),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF02398c),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                    vertical: 10,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CashierPage()),
                  );
                },
                child: const Text(
                  "ListView Cashier",
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ),
            ),
          ],
        ),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: Text("Home Page"),
              onTap: () {
                Navigator.pushNamed(context, "/home");
              },
            ),
            Divider(),

            ListTile(
              title: Text("ListView Cashier"),
              onTap: () {
                Navigator.pushNamed(context, "/cashier");
              },
            ),
            Divider(),
             
            ListTile(
              title: Text("Dashboard UI"),
              onTap: () {
                Navigator.pushNamed(context, "/dashboard");
              },
            ),
            Divider(),

            ListTile(
              title: Text("Settings UI"),
              onTap: () {
                Navigator.pushNamed(context, "/settings");
              },
            ),
            Divider(),

            ListTile(
              title: Text("Widget Animation"),
              onTap: () {
                Navigator.pushNamed(context, "/animation");
              },
            ),
            Divider(),

            ListTile(
              title: Text("Widget Weather using API"),
              onTap: () { 
                Navigator.pushNamed(context, "/weather");
              },
            ),
            Divider(),

            ListTile(
              title: Text("Widget Change Weather"),
              onTap: () { 
                Navigator.pushNamed(context, "/weather_update");
              },
            ),
            Divider(),

            ListTile(
              title: Text("Anime API"),
              onTap: () { 
                Navigator.pushNamed(context, "/animeAPI");
              },
            ),
            Divider(),

          ],
        ),
      ),
    );
  }
}