import 'package:flutter/material.dart';
import 'package:widget_dasar/settings_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Carrier", style: TextStyle(fontWeight: FontWeight.bold),),
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Center(
              child: Icon(
                Icons.camera_enhance,
                color: Colors.white,
                size: 80,
              ),
            ),
          ),

          SizedBox(height: 20),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        side: BorderSide(
                          color: Colors.blue,
                          width: 1.5,
                        ),
                      ),
                      onPressed: () {},
                      child: Row(
                        children: [
                          Icon(Icons.star, color: Colors.blue, size: 30,),
                          Text("Favorite", style: TextStyle(color: Colors.blue, fontSize: 22,),),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 20),

                    Expanded(child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        side: BorderSide(
                          color: Colors.blue,
                          width: 1.5,
                        ),
                      ),
                      onPressed: () {},
                      child: Row(
                        children: [
                          Icon(Icons.share, color: Colors.blue, size: 30,),
                          Text("Share", style: TextStyle(color: Colors.blue, fontSize: 22,),),
                        ],
                      ),
                    ),
                  ),
                  ],
                ),
                SizedBox(height: 20),
                      ElevatedButton(
                      style: OutlinedButton.styleFrom(backgroundColor: Colors.blue,
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        side: BorderSide(
                          color: Colors.blue,
                          width: 1.5,
                        ),
                      ),
                      onPressed: () {},
                      child: Center(child: Text("Save As", style: TextStyle(color: Colors.white, fontSize: 22,),)),
                    ),

                    SizedBox(height: 15),

                      OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        side: BorderSide(
                          color: Colors.blue,
                          width: 1.5,
                        ),
                      ),
                      onPressed: () {},
                      child: Center(child: Text("Cancel", style: TextStyle(color: Colors.blue, fontSize: 22,),)),
                    ),

                    SizedBox(height: 15),

                      GestureDetector(
                        onTap: () {},
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            side: BorderSide(
                              color: Colors.blue,
                              width: 1.5,
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SettingsUi()),
                            );
                          },
                          child: Center(child: Text("Settings", style: TextStyle(color: Colors.blue, fontSize: 22,),)),
                        ),
                      ),
              ],
            ),
          )
        ],
      )
    );
  }
}