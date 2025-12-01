import 'package:flutter/material.dart';

class CashierPage extends StatefulWidget {
  const CashierPage({super.key});

  @override
  State<CashierPage> createState() => _CashierPageState();
}

class _CashierPageState extends State<CashierPage> {
  List<Map<String, dynamic>> products = [
    {
      "name": "Kucing Haji 2 Bulan",
      "stock": 8,
      "price": 100000,
      "image": "assets/images/product1.jpg",
      "quantity": 0,
    },
    {
      "name": "Kucing Anggora 3 Bulan",
      "stock": 5,
      "price": 150000,
      "image": "assets/images/product2.jpg",
      "quantity": 0,
    },
    {
      "name": "Kucing Persia 1 Bulan",
      "stock": 10,
      "price": 200000,
      "image": "assets/images/product3.jpg",
      "quantity": 0,
    },
    {
      "name": "Kucing Mainecoon 4 Bulan",
      "stock": 3,
      "price": 250000,
      "image": "assets/images/product4.jpg",
      "quantity": 0,
    },
    {
      "name": "Kucing Siamese 2 Bulan",
      "stock": 7,
      "price": 180000,
      "image": "assets/images/product5.jpg",
      "quantity": 0,
    },
  ];

  int totalItem = 0;
  int totalPrice = 0;

  // tambah item keranjang
  Future<void> TambahItemBeli(int index) async {
    final int price = (products[index]['price'] ?? 0);

    setState(() {
      products[index]['stock']--;
      products[index]['quantity']++;
      totalItem++;

      // Perbaikan anti NaN
      totalPrice = (totalPrice + price);
    });
  }

  // kurang item keranjang
  Future<void> KurangItemBeli(int index) async {
    final int price = (products[index]['price'] ?? 0);

    if (products[index]['quantity'] > 0) {
      setState(() {
        products[index]['stock']++;
        products[index]['quantity']--;
        totalItem--;

        // Anti minus dan anti NaN
        totalPrice = (totalPrice - price);
        if (totalPrice < 0) totalPrice = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Cashier App", style: TextStyle(fontSize: 28)),
                Text("Semoga harimu menyenangkan",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 20),

                // SEARCH BAR
                TextFormField(
                  decoration: InputDecoration(
                    hintText: "cari produk",
                    hintStyle: TextStyle(color: Colors.grey[400]),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                SizedBox(height: 20),

                // LIST PRODUK
                Expanded(
                  child: ListView.separated(
                    separatorBuilder: (context, index) => SizedBox(height: 10),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return Container(
                        width: double.infinity,
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            // GAMBAR
                            Container(
                              height: 120,
                              width: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  bottomLeft: Radius.circular(10),
                                ),
                                image: DecorationImage(
                                  image: AssetImage(products[index]['image']),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),

                            SizedBox(width: 10),

                            // TEXT
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(products[index]['name'],
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w500)),
                                  Text("Stock: ${products[index]['stock']}",
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey[600])),
                                  Text("Rp. ${products[index]['price']}",
                                      style: TextStyle(
                                          fontSize: 16,
                                          color: Colors.grey[600])),
                                ],
                              ),
                            ),

                            // TOMBOL + / -
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    KurangItemBeli(index);
                                  },
                                  icon: Icon(Icons.remove_circle_outline,
                                      color: Colors.red),
                                ),

                                SizedBox(
                                  width: 30,
                                  child: Center(
                                    child: Text(
                                      "${products[index]['quantity']}",
                                      style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18),
                                    ),
                                  ),
                                ),

                                IconButton(
                                  onPressed: () {
                                    if (products[index]['stock'] > 0) {
                                      TambahItemBeli (index);
                                    } else {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text("Stok habis!"),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                    }
                                  },
                                  icon: Icon(Icons.add_circle_outline,
                                      color: Colors.green),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 80),
                
              ],
            ),
          ),

          // TOTAL BUTTON
          Padding(
            padding: const EdgeInsets.all(20),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: EdgeInsets.all(25),
                  minimumSize: Size(double.infinity, 50),
                ),
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total ($totalItem Item) = Rp. $totalPrice",
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.white),
                    ),
                    Icon(Icons.shopping_cart_outlined,
                        color: Colors.white, size: 26),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
