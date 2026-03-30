import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project/view/babies_categories.dart';
import 'package:project/view/cart.dart';
import 'package:project/view/favorite.dart';
import 'package:project/view/home_Page_UI.dart';
import 'package:project/view/men_categories.dart';
import 'package:project/view/women_categories.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 80.0,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft, // Start from the left
                end: Alignment.centerRight, // End at the right
                colors: [
                  Color.fromRGBO(6, 40, 30, 1),
                  Color.fromRGBO(12, 81, 61, 1),
                ],
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  // Add your onTap functionality here, e.g., toggle a favorite status or show a message
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (context) {
                    return const FavoritesScreen();
                  }));
                },
                child: const Icon(
                  Icons.favorite_outline,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context)
                      .push(MaterialPageRoute(builder: (context) {
                    return const Cart();
                  }));
                },
                child: const Icon(
                  Icons.shopping_bag_outlined,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            ),
          ],
          title: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/Nysa.jpg',
                height: 50,
                width: 50,
              ),
              const SizedBox(width: 10),
              Text(
                "NYSA JEWELS & CO.",
                style: GoogleFonts.quicksand(
                  fontSize: 18,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          centerTitle: true,
        ),
        drawer: Drawer(
          // shadowColor: Colors.amber,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                /// Header of the Drawer
                Material(
                  child: InkWell(
                    onTap: () {
                      /// Close Navigation drawer before
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const home_Page()),
                      );
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.centerLeft, // Start from the left
                          end: Alignment.centerRight, // End at the right
                          colors: [
                            Color.fromRGBO(6, 40, 30, 1),
                            Color.fromRGBO(12, 81, 61, 1),
                          ],
                        ),
                      ),
                      padding: EdgeInsets.only(
                          top: MediaQuery.of(context).padding.top, bottom: 24),
                      child: const Column(
                        children: [
                          CircleAvatar(
                            radius: 52,
                            backgroundImage: NetworkImage(
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTF6xmrryKWOpEBFw96uOo5sOW0JGkwV1mjkw&s'
                                //'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxzZWFyY2h8Mnx8c21pbHklMjBmYWNlfGVufDB8fDB8fA%3D%3D&auto=format&fit=crop&w=500&q=60'
                                ),
                          ),
                          SizedBox(
                            height: 12,
                          ),
                          Text(
                            'Virat',
                            style: TextStyle(fontSize: 28, color: Colors.white),
                          ),
                          Text(
                            'virat@gmail.com',
                            style: TextStyle(fontSize: 14, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                /// Header Menu items
                Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.home_outlined),
                      title: const Text('Home'),
                      onTap: () {
                        /// Close Navigation drawer before
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const home_Page()),
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.favorite_border),
                      title: const Text('Favourites'),
                      onTap: () {
                        /// Close Navigation drawer before
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => FavoritesScreen()),
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.category),
                      title: const Text('Category'),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const Categories()),
                        );
                      },
                    ),
                    ListTile(
                      leading: const Icon(Icons.account_circle),
                      title: const Text('Accont'),
                      onTap: () {},
                    ),
                    const Divider(
                      color: Colors.black45,
                    ),
                    ListTile(
                      leading: const Icon(Icons.call),
                      title: const Text('Contact us'),
                      onTap: () {},
                    ),
                    ListTile(
                      leading: const Icon(Icons.notifications_outlined),
                      title: const Text('Notifications'),
                      onTap: () {},
                    ),
                    ListTile(
                      leading: const Icon(Icons.logout),
                      title: const Text('Logout'),
                      onTap: () {},
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
        body: ListView(children: [
          const SizedBox(
            height: 15,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                return const WomenCategories();
              }));
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              height: 200,
              width: 400,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
              child: Image.asset(
                'assets/women_categories.jpg',
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                return const MenCategories();
              }));
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              height: 200,
              width: 400,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
              child: Image.asset(
                'assets/men_categories.jpg',
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                return const BabiesCategories();
              }));
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              height: 200,
              width: 400,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: const Offset(0, 3), // changes position of shadow
                  ),
                ],
              ),
              child: Image.asset(
                'assets/babies_categories.jpg',
                fit: BoxFit.fitWidth,
              ),
            ),
          ),
        ]));
  }
}
