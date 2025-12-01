import 'package:flutter/material.dart';

class DrawerPage extends StatelessWidget {
  const DrawerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Drawer Page"),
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

          ],
        ),
      ),
    );
  }
}