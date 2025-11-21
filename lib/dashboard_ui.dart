import 'package:flutter/material.dart';

class DashboardUiPage extends StatelessWidget {
      DashboardUiPage({super.key});

  //==DATA DUMMY SERVICE==
  final List<Map<String, dynamic>> dummyServices = [
  {
    "name": "Expert Clean Service",
    "price": "Rp 150.000",
    "rating": 4.4,
    "reviews": 120,
    "image": "assets/images/product1.jpg",
    "hire": "Plumber", 
  },
  {
    "name": "Expert Plumbing Fix",
    "price": "Rp 200.000",
    "rating": 4.5,
    "reviews": 100,
    "image": "assets/images/product2.jpg",
    "hire": "Plumber",
  },
  {
    "name": "Electrician Services",
    "price": "Rp 180.000",
    "rating": 4.5,
    "reviews": 150,
    "image": "assets/images/product3.jpg",
    "hire": "Electrician",
  },
  {
    "name": "Deep Home Cleaning",
    "price": "Rp 280.000",
    "rating": 4.5,
    "reviews": 130,
    "image": "assets/images/product4.jpg",
    "hire": "Cleaner",
  },
  {
    "name": "Expert More",
    "price": "Rp 280.000.000",
    "rating": 5,
    "reviews": "1.3k",
    "image": "assets/images/product5.jpg",
    "hire": "More", 
  },
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ===== APP BAR =====
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            // Foto Profile
            CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage("assets/images/cat-work.jpg"),
            ),

            SizedBox(width: 10),

            //===NAMA===
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Hello👋", style: TextStyle(fontSize: 14, color: Colors.grey)),
                Text("Muhammad Arizqy Khylmi Alkazhia",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,)),
              ],
            ),

            Spacer(),

            //===ICON NOTIF===
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black12, blurRadius: 4),
                ],
              ),
              child: Icon(Icons.notifications),
            ),
          ],
        ),
      ),

      //====BODY=====
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              
              //===SEARCH===
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 6,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Search for any service...",
                          hintStyle: TextStyle(color: Colors.grey[500]),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: Icon(
                              Icons.search,
                              color: Colors.orange,
                              size: 26,
                            ),
                          ),
                          suffixIconConstraints: BoxConstraints(
                            minWidth: 40,
                            minHeight: 40,
                          ),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 15),

                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(Icons.filter_list),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // ===== CARD PROMO =====
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Colors.blue[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Save 25% Today!",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Exclusive Discounts",
                            style:
                                TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "On Home Service",
                            style:
                                TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: EdgeInsets.symmetric(horizontal: 35),
                            ),
                            child: Text(
                              "Book Now",
                              style: TextStyle(color: Colors.white),
                            ),
                          )
                        ],
                      ),
                    ),

                    SizedBox(width: 10),

                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/images/cat-employee.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25),

              // TITLE ROW
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Most Booked Services",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 25),

              // ========= 4 ITEM BARIS 1 =========
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(Icons.plumbing_rounded,
                            size: 32, color: Colors.orange),
                      ),
                      SizedBox(height: 8),
                      Text("Plumber",
                          style:
                              TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),

                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child:
                            Icon(Icons.electric_bolt, size: 32, color: Colors.orange),
                      ),
                      SizedBox(height: 8),
                      Text("Electrician",
                          style:
                              TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),

                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(Icons.carpenter,
                            size: 32, color: Colors.orange),
                      ),
                      SizedBox(height: 8),
                      Text("Carpenter",
                          style:
                              TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),

                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(Icons.format_paint,
                            size: 32, color: Colors.orange),
                      ),
                      SizedBox(height: 8),
                      Text("Painter",
                          style:
                              TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 30),

              // ========= 4 ITEM BARIS 2 =========
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(Icons.engineering,
                            size: 32, color: Colors.orange),
                      ),
                      SizedBox(height: 8),
                      Text("Mason",
                          style:
                              TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),

                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(Icons.construction,
                            size: 32, color: Colors.orange),
                      ),
                      SizedBox(height: 8),
                      Text("Welder",
                          style:
                              TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),

                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child:
                            Icon(Icons.roofing_rounded, size: 32, color: Colors.orange),
                      ),
                      SizedBox(height: 8),
                      Text("Roofer",
                          style:
                              TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),

                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 6,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(Icons.more_horiz_outlined,
                            size: 32, color: Colors.orange),
                      ),
                      SizedBox(height: 8),
                      Text("More",
                          style:
                              TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 25),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular Near You",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "View All",
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),

              SizedBox(height: 25),

              Column(
                children: List.generate(dummyServices.length, (index) {
                  final item = dummyServices[index];

                  return Container(
                    padding: EdgeInsets.all(15),
                    margin: EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // ===== ROW IMAGE + TEXT + BUTTON =====
                        Row(
                          children: [
                            // IMAGE
                            ClipRRect(
                              borderRadius: BorderRadius.circular(50),
                              child: Image.asset(
                                item["image"],
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                            ),

                            SizedBox(width: 15),

                            // TEXT SECTION
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item["name"],
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  SizedBox(height: 6),

                                  Text(
                                    item["price"],
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: Colors.orange,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),

                                  SizedBox(height: 6),

                                  Row(
                                    children: [
                                      Icon(Icons.star, color: Colors.amber, size: 18),
                                      SizedBox(width: 4),
                                      Text(
                                        "${item["rating"]} (${item["reviews"]} reviews)",
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.grey[700],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // BUTTON KANAN
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 16),
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                item["hire"],
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20),

                        // ===== BUTTON VIEW PROFILE + BOOK NOW =====
                        Row(
                          children: [
                            // VIEW PROFILE
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.grey.shade300),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.remove_red_eye,
                                        size: 20, color: Colors.black87),
                                    SizedBox(width: 8),
                                    Text(
                                      "View Profile",
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(width: 12),

                            // BOOK NOW
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Center(
                                  child: Text(
                                    "Book Now",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
