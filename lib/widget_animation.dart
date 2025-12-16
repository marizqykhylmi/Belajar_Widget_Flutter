import 'package:flutter/material.dart';

class AnimationPage extends StatefulWidget {
  const AnimationPage({super.key});

  @override
  State<AnimationPage> createState() => _AnimationPageState();
}

class _AnimationPageState extends State<AnimationPage> {
  double boxsize = 120;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text("Widget Animation Flutter"),
              background: Hero(
                tag: 'Here',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(0),
                  child: Image.network(
                    "https://picsum.photos/seed/picsum/200/300",
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // =================== PAGEVIEW ===================
          SliverToBoxAdapter(
            child: SizedBox(
              height: 200,
              child: PageView(
                children: [
                  contohWidget("page 1", Colors.black),
                  contohWidget("page 2", Colors.red),
                  contohWidget("page 3", Colors.blue),
                  contohWidget("page 4", Colors.purple),
                ],
              ),
            ),
          ),

          // =================== ANIMATED CONTAINER ===================
          SliverToBoxAdapter(
            child: Center(
              child: InkWell(
                onTap: () {
                  setState(() {
                    boxsize = boxsize == 120 ? 100 : 120;
                  });
                },
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  margin: EdgeInsets.all(20),
                  height: boxsize,
                  width: boxsize,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(boxsize / 6),
                  ),
                  child: Center(
                    child: Text(
                      "Klik !",
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // =================== LIST ===================
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return ListTile(
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      'https://picsum.photos/id/$index/300/300',
                      width: 100,
                      height: 100,
                      fit: BoxFit.cover,
                    ),
                  ),
                  title: Text("Item ${index + 1}"),
                  subtitle: Text("Subtitle ${index + 1}"),
                );
              },
              childCount: 5,
            ),
          ),

          // =================== GRID FIX ===================
          SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          'https://picsum.photos/id/$index/500/500',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text("Item $index"),
                  ],
                );
              },
              childCount: 6,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 10,
              childAspectRatio: 0.9, // BIAR GAK KEPENDEKAN
            ),
          ),
        ],
      ),
    );
  }
}

Widget contohWidget(String title, Color color) {
  return Container(
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
      child: Text(title, style: TextStyle(color: Colors.white)),
    ),
  );
}
