import 'package:card_loading/card_loading.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Map<String, dynamic>> favData = [];
  List<String> favIds = []; // Store the IDs for accurate removal
  bool _isLoading = true; // Track if the data is loading

  Future<void> getFavData() async {
    DocumentSnapshot userDoc = await FirebaseFirestore.instance
        .collection("users")
        .doc(FirebaseAuth.instance.currentUser!.uid)
        .get();

    favIds = List<String>.from(userDoc['favourites'] ?? []);
    favData.clear();

    for (String favId in favIds) {
      DocumentSnapshot productDoc = await FirebaseFirestore.instance
          .collection("products")
          .doc(favId)
          .get();
      favData.add({
        ...?productDoc.data() as Map<String, dynamic>?,
        'id': favId, // Include the ID for easy reference
      });
    }

    setState(() {
      _isLoading = false; // Set loading to false when data is fetched
    });
  }

  @override
  void initState() {
    super.initState();
    getFavData();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Favorites")),
        body: const Center(
          child: Text("Please log in to view your favorites."),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child:
              const Icon(Icons.arrow_back_ios, size: 35, color: Colors.white),
        ),
        title: Text(
          "Favorite",
          style: GoogleFonts.quicksand(
              fontSize: 27, color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Color.fromRGBO(6, 40, 30, 1),
                Color.fromRGBO(12, 81, 61, 1)
              ],
            ),
          ),
        ),
      ),
      body: _isLoading
          ? GridView.builder(
              padding: const EdgeInsets.all(8.0),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.8,
              ),
              itemCount: 6, // Set a fixed count for the loading placeholders
              itemBuilder: (context, index) {
                return const CardLoading(
                  height: 100,
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                  margin: EdgeInsets.only(bottom: 10),
                );
              },
            )
          : favData.isEmpty
              ? Center(
                  child: SizedBox(
                      height: double.infinity,
                      width: double.infinity,
                      child: Image.asset(
                        "assets/no_favorites.png",
                        fit: BoxFit.contain,
                      )),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(8.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.7,
                  ),
                  itemCount: favData.length,
                  itemBuilder: (context, index) {
                    final product = favData[index];
                    return Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  margin: const EdgeInsets.all(10),
                                  height: 150,
                                  width: double.infinity,
                                  child: Image.network(
                                    product['imageUrl'] ?? '',
                                    fit: BoxFit.cover,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Icon(Icons.error),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.only(top: 4, left: 10),
                                  child: Text(
                                    product['productName'] ?? 'Product Name',
                                    style: GoogleFonts.caladea(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.only(top: 3, left: 10),
                                  child: Text(
                                      "Weight: ${product['productWeight'] ?? 'N/A'}"),
                                ),
                                Padding(
                                  padding:
                                      const EdgeInsets.only(top: 3, left: 10),
                                  child: Text(
                                    "₹${product['productPrice'] ?? 'N/A'}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Positioned(
                              top: 5,
                              right: 5,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.cancel_rounded,
                                  color: Colors.grey,
                                  size: 30,
                                ),
                                onPressed: () async {
                                  // Remove the item from favorites
                                  final productId = product['id'];
                                  await FirebaseFirestore.instance
                                      .collection("users")
                                      .doc(user.uid)
                                      .update({
                                    'favourites':
                                        FieldValue.arrayRemove([productId])
                                  });
                                  getFavData(); // Refresh the UI
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
