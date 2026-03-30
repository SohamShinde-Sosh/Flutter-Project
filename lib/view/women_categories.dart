import 'dart:async';
import 'dart:developer';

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

class WomenCategories extends StatefulWidget {
  const WomenCategories({super.key});

  @override
  State<WomenCategories> createState() => _WomenCategoriesState();
}

class _WomenCategoriesState extends State<WomenCategories> {
  late CarouselSliderController womenCarouselController;
  List FetchData = [];

  int innerCurrentPage = 0;

  void initState() {
    fetchData();
    womenCarouselController = CarouselSliderController();
    super.initState();
  }

  void fetchData() async {
    try {
      QuerySnapshot response = await FirebaseFirestore.instance
          .collection("products")
          .where("productCategories",
              isEqualTo: "Women") // Filter for Men category
          .get();

      for (int i = 0; i < response.docs.length; i++) {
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
      setState(() {}); // Refresh the UI with the new data
    } catch (e) {}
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
              return const Categories();
            }));
            // final navigationState = navigationKey.currntState!;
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
          "Women Categories",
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
                          carouselController: womenCarouselController,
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
                                womenCarouselController.animateToPage(index);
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
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: FetchData.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // Two items in each row
                      mainAxisSpacing: 10, // Spacing between rows
                      crossAxisSpacing: 10, // Spacing between columns
                      childAspectRatio: 0.7, // Adjust the height-to-width ratio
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Container(
                                      margin: const EdgeInsets.all(10),
                                      height: 150,
                                      width: double.infinity,
                                      child: Image.network(
                                        FetchData[index].imageUrl,
                                        fit: BoxFit.cover,
                                        loadingBuilder: (BuildContext context,
                                            Widget child,
                                            ImageChunkEvent? loadingProgress) {
                                          if (loadingProgress == null) {
                                            // Image has finished loading
                                            return child;
                                          } else {
                                            // Display loading animation
                                            return Center(
                                              child: CircularProgressIndicator(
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
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(top: 4, left: 10),
                                    child: Expanded(
                                      child: Text(
                                        _fetchdata.productName,
                                        style: GoogleFonts.caladea(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 20,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(top: 3, left: 10),
                                    child: Text(
                                      _fetchdata.productType,
                                      style: GoogleFonts.caladea(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 17,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(top: 3, left: 10),
                                    child: Text(
                                      "₹ ${_fetchdata.productPrice}",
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
