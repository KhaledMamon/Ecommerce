import 'package:e_commerce/categort_Style.dart';
import 'package:flutter/material.dart';
import 'package:e_commerce/product_page.dart';

class Ecommerc extends StatefulWidget {
  const Ecommerc({super.key});

  @override
  State<Ecommerc> createState() => _EcommercState();
}

class _EcommercState extends State<Ecommerc> {
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();
  void openDrawer() => scaffoldKey.currentState!.openEndDrawer();

  int currentIndex = 0;

  List bestSelling = [
    {
      'name': ' Iphone 14 Pro Max',
      'price': '  999',
      'image': 'apple-iphone-17-pro-max-1.jpg',
    },
    {
      'name': ' MacBook Pro',
      'price': '  1999',
      'image': 'apple-iphone-17-pro-max-1.jpg',
    },
    {
      'name': ' Dell XPS 13',
      'price': '  1499',
      'image': 'apple-iphone-17-pro-max-1.jpg',
    },
    {
      'name': ' Samsung Galaxy S21',
      'price': '  799',
      'image': 'apple-iphone-17-pro-max-1.jpg',
    },
    {
      'name': ' Apple Watch Series 7',
      'price': '  399',
      'image': 'apple-iphone-17-pro-max-1.jpg',
    },
    {
      'name': ' iPad Pro',
      'price': '  1099',
      'image': 'apple-iphone-17-pro-max-1.jpg',
    },
    {
      'name': ' Sony WH-1000XM4',
      'price': '  349',
      'image': 'apple-iphone-17-pro-max-1.jpg',
    },
    {
      'name': ' Google Pixel 6',
      'price': '  599',
      'image': 'apple-iphone-17-pro-max-1.jpg',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // bottom navigation bar
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color.fromARGB(255, 169, 169, 169),
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black45,
          selectedFontSize: 20,
          unselectedFontSize: 17,
          iconSize: 30,
          currentIndex: currentIndex,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          // elevation: 50,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              label: 'Shop',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outlined),
              label: 'Profile',
            ),
          ],
        ),
        key: scaffoldKey,
        backgroundColor: Colors.white,
        // drawer
        endDrawer: Drawer(
          width: 250,
          child: ListView(
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Color.fromARGB(255, 227, 227, 227),
                ),
                child: Text(
                  'Drawer Header',
                  style: TextStyle(
                    color: Color.fromARGB(255, 44, 44, 44),
                    fontSize: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
        body: ListView(
          padding: EdgeInsets.all(20),
          children: [
            // search bar and menu icon
            Row(
              children: [
                Expanded(
                  child: TextField(
                    onSubmitted: (value) {
                      // print("onSubmitted: $value");
                    },
                    keyboardType: TextInputType.name,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.search),
                      hintText: "Search",
                      filled: true,
                      fillColor: const Color.fromARGB(255, 236, 234, 234),
                    ),
                  ),
                ),
                TextButton(
                  onPressed: openDrawer,
                  child: Icon(Icons.menu, size: 30, color: Colors.black),
                ),
              ],
            ),
            SizedBox(height: 20),

            Text(
              'Category',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            // category list
            SizedBox(
              height: 120,
              width: double.infinity,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  CategoryStyle(
                    nameCategory: 'phone',
                    iconCategory: Icons.phone_android,
                    onPressedCategory: () {},
                  ),
                  SizedBox(width: 20),

                  CategoryStyle(
                    nameCategory: 'laptop',
                    iconCategory: Icons.laptop_chromebook,
                    onPressedCategory: () {},
                  ),
                  SizedBox(width: 20),

                  CategoryStyle(
                    nameCategory: 'pc',
                    iconCategory: Icons.laptop_mac,
                    onPressedCategory: () {},
                  ),
                  SizedBox(width: 20),

                  CategoryStyle(
                    nameCategory: 'computer',
                    iconCategory: Icons.laptop_rounded,
                    onPressedCategory: () {},
                  ),
                  SizedBox(width: 20),

                  CategoryStyle(
                    nameCategory: 'watch',
                    iconCategory: Icons.watch,
                    onPressedCategory: () {},
                  ),
                  SizedBox(width: 20),
                  CategoryStyle(
                    nameCategory: 'phone',
                    iconCategory: Icons.phone_android,
                    onPressedCategory: () {},
                  ),
                  SizedBox(width: 20),

                  CategoryStyle(
                    nameCategory: 'laptop',
                    iconCategory: Icons.laptop_chromebook,
                    onPressedCategory: () {},
                  ),
                  SizedBox(width: 20),

                  CategoryStyle(
                    nameCategory: 'pc',
                    iconCategory: Icons.laptop_mac,
                    onPressedCategory: () {},
                  ),
                  SizedBox(width: 20),

                  CategoryStyle(
                    nameCategory: 'computer',
                    iconCategory: Icons.laptop_rounded,
                    onPressedCategory: () {},
                  ),
                  SizedBox(width: 20),

                  CategoryStyle(
                    nameCategory: 'watch',
                    iconCategory: Icons.watch,
                    onPressedCategory: () {},
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            Text(
              'Best Selling',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            GridView.builder(
              // padding: EdgeInsets.all(10),
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Number of columns
                crossAxisSpacing: 10.0, // Spacing between columns
                mainAxisSpacing: 10.0, // Spacing between rows
                mainAxisExtent: 200.0,
              ),
              itemCount: 8,
              itemBuilder: (context, i) {
                return InkWell(
                  onTap: () {
                    // Navigate to product page
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductPage(data: bestSelling[i]),
                      ),
                    );
                  },
                  child: Card(
                    color: Color.fromRGBO(225, 225, 225, 1),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        SizedBox(
                          width: double.infinity,
                          height: 130,
                          child: Image.asset(
                            bestSelling[i]['image'],
                            width: 140,
                            height: 30,
                          ),
                        ),
                        Text(
                          bestSelling[i]['name'],
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          bestSelling[i]['price'] + ' USD',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
