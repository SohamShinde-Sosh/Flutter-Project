import 'dart:async';
import 'dart:developer';

import 'package:card_loading/card_loading.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project/image_slider/image_slider.dart';
import 'package:project/image_slider/image_viewer_helper.dart';
import 'package:project/model/product_model.dart';
import 'package:project/view/cart.dart';
import 'package:project/view/categories.dart';
import 'package:project/view/favorite.dart';
import 'package:project/view/home_Page_UI.dart';
import 'package:project/view/product_details.dart';

import '../model/product_model.dart';

class MenCategories extends StatefulWidget {
  const MenCategories({super.key});

  @override
  State<MenCategories> createState() => _MenCategoriesState();
}

class _MenCategoriesState extends State<MenCategories> {
  List FetchData = [];
  late CarouselSliderController menCarouselController;
  bool _isLoading = true; // Track if the data is loading

  int innerCurrentPage = 0;

  void initState() {
    fetchData();
    menCarouselController = CarouselSliderController();
    super.initState();
  }

  void fetchData() async {
    try {
      QuerySnapshot response = await FirebaseFirestore.instance
          .collection("products")
          .where("productCategories",
              isEqualTo: "Men") // Filter for Men category
          .get();

      for (int i = 0; i < response.docs.length; i++) {
        log("NAME :- ${response.docs[i]['productName']}");
        log("PRICE :- ${response.docs[i]['productPrice']}");
        log("Weight :- ${response.docs[i]['productWeight']}");
        log("Type :- ${response.docs[i]['productType']}");

        log("Categories :- ${response.docs[i]['productCategories']}");

        FetchData.add(NysaProduct(
          productId: response.docs[i].id,
          productName: response.docs[i]['productName'],
          productPrice: response.docs[i]['productPrice'],
          productWeight: response.docs[i]['productWeight'],
          //    productID: response.docs[i]['productID'],
          productCategories: response.docs[i]['productCategories'],
          productType: response.docs[i]['productType'],
          imageUrl: response.docs[i]['imageUrl'],
          relatedImageUrls: response.docs[i]['relatedImageUrls'],
        ));
      }
      setState(() {
        _isLoading = false; // Set loading to false when data is fetched
      }); // Refresh the UI with the new data
    } catch (e) {
      log("Error fetching data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          GestureDetector(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) {
                return const Cart();
              }));
            },
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(
                Icons.shopping_bag_outlined,
                color: Colors.white,
                size: 30,
              ),
            ),
          )
        ],
        leading: GestureDetector(
          onTap: () {
            Navigator.of(context).pop(MaterialPageRoute(builder: (context) {
              return const home_Page();
            }));
          },
          child: const Icon(
            Icons.arrow_back_ios,
            size: 35,
            color: Colors.white,
          ),
        ),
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
        title: Text(
          "Men Categories",
          style: GoogleFonts.quicksand(
            fontSize: 27,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              children: [
                const SizedBox(
                  height: 0.25,
                ),
                SizedBox(
                  height: 300,
                  width: 400,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // Carousel
                      Positioned.fill(
                        child: CarouselSlider(
                          carouselController: menCarouselController,
                          items: AppData.homepage.map((imagePath) {
                            return Builder(
                              builder: (BuildContext context) {
                                return ImageViewerHelper.show(
                                  context: context,
                                  url: imagePath,
                                );
                              },
                            );
                          }).toList(),
                          options: CarouselOptions(
                            enlargeCenterPage: true,
                            autoPlay: true,
                            enableInfiniteScroll: true,
                            viewportFraction: 0.8,
                            onPageChanged: (index, reason) {
                              setState(() {
                                innerCurrentPage = index;
                              });
                            },
                          ),
                        ),
                      ),

                      // Indicators
                      Positioned(
                        bottom: 20, // Adjusted for better readability
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children:
                              List.generate(AppData.homepage.length, (index) {
                            bool isSelected = innerCurrentPage == index;
                            return GestureDetector(
                              onTap: () {
                                menCarouselController.animateToPage(index);
                              },
                              child: AnimatedContainer(
                                width: isSelected ? 55 : 17,
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 6),
                                height: 10,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? Colors.green.shade400
                                      : Colors.grey.shade300,
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                duration: const Duration(milliseconds: 300),
                                curve: Curves.ease,
                              ),
                            );
                          }),
                        ),
                      ),
                    ],
                  ),
                ),
                // GridView
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: _isLoading
                      ? GridView.builder(
                          padding: const EdgeInsets.all(8.0),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 10,
                            crossAxisSpacing: 10,
                            childAspectRatio: 0.8,
                          ),
                          itemCount:
                              6, // Set a fixed count for the loading placeholders
                          itemBuilder: (context, index) {
                            return const CardLoading(
                              height: 100,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10)),
                              margin: EdgeInsets.only(bottom: 10),
                            );
                          },
                        )
                      : GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: FetchData.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, // Two items in each row
                            mainAxisSpacing: 10, // Spacing between rows
                            crossAxisSpacing: 10, // Spacing between columns
                            childAspectRatio:
                                0.7, // Adjust the height-to-width ratio
                          ),
                          itemBuilder: (context, index) {
                            final _fetchdata = FetchData[index];
                            return GestureDetector(
                              onTap: () {
                                // Navigate to product details
                                Navigator.of(context)
                                    .push(MaterialPageRoute(builder: (context) {
                                  return Productscreen(
                                    fetchdata: _fetchdata,
                                  );
                                }));
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.all(10),
                                          height: 150,
                                          width: double.infinity,
                                          child: Image.network(
                                            FetchData[index].imageUrl,
                                            fit: BoxFit.cover,
                                            loadingBuilder:
                                                (BuildContext context,
                                                    Widget child,
                                                    ImageChunkEvent?
                                                        loadingProgress) {
                                              if (loadingProgress == null) {
                                                // Image has finished loading
                                                return child;
                                              } else {
                                                // Display loading animation
                                                return Center(
                                                  child:
                                                      CircularProgressIndicator(
                                                    value: loadingProgress
                                                                .expectedTotalBytes !=
                                                            null
                                                        ? loadingProgress
                                                                .cumulativeBytesLoaded /
                                                            (loadingProgress
                                                                    .expectedTotalBytes ??
                                                                1)
                                                        : null,
                                                  ),
                                                );
                                              }
                                            },
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 4, left: 10),
                                          child: Text(
                                            FetchData[index].productName,
                                            style: GoogleFonts.caladea(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 20,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 2, left: 10),
                                          child: Text(
                                            FetchData[index].productType,
                                            style: GoogleFonts.caladea(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 17,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              top: 2, left: 10),
                                          child: Text(
                                            "₹ ${FetchData[index].productPrice}",
                                            style: GoogleFonts.caladea(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 18,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
