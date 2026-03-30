import 'package:card_loading/card_loading.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project/view/cart_orders.dart';
import 'package:project/view/home_Page_UI.dart';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project/view/cart_orders.dart';

class Cart extends StatefulWidget {
  const Cart({Key? key}) : super(key: key);

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  List<Map<String, dynamic>?> _cartItems = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchCartItems();
  }

  Future<void> _fetchCartItems() async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      _showSnackBar('You must be logged in to view the cart.');
      return;
    }

    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (userDoc.exists) {
        final cart = List<String>.from(userDoc['cart'] ?? []);
        final cartProducts = await Future.wait(cart.map((productId) async {
          try {
            final productDoc = await FirebaseFirestore.instance
                .collection('products')
                .doc(productId)
                .get();
            if (productDoc.exists) {
              return {
                ...productDoc.data()!,
                'id': productDoc.id,
              };
            }
          } catch (e) {
            print('Error fetching product $productId: $e');
          }
          return null;
        }).toList());

        setState(() {
          _cartItems = cartProducts.where((item) => item != null).toList();
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error fetching cart: $e');
      _showSnackBar('Failed to fetch cart: $e');
    }
  }

  double _calculateTotalPrice() {
    return _cartItems.fold(0.0, (sum, item) {
      final price = item?['productPrice'] ?? '0.0';
      double parsedPrice = double.tryParse(price.toString()) ?? 0.0;
      return sum + parsedPrice;
    });
  }

  Future<void> _removeFromCart(String productId) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      _showSnackBar('You must be logged in to remove items.');
      return;
    }

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .update({
        'cart': FieldValue.arrayRemove([productId]),
      });

      setState(() {
        _cartItems.removeWhere((item) => item?['id'] == productId);
      });

      _showSnackBar('Item removed from cart.');
    } catch (e) {
      _showSnackBar('Failed to remove item: $e');
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child:
              const Icon(Icons.arrow_back_ios, size: 35, color: Colors.white),
        ),
        title: Text(
          "Cart",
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
      body: _cartItems.isEmpty
          ? Center(
              child: SizedBox(
                  height: double.infinity,
                  width: double.infinity,
                  child: Image.asset(
                    "assets/no_cart.jpg",
                    fit: BoxFit.contain,
                  )),
            )
          : Column(
              children: [
                _isLoading
                    ? Expanded(
                        child: ListView.builder(
                          itemCount: 5, // Display 5 loaders as placeholders
                          itemBuilder: (context, index) {
                            return const Padding(
                              padding: EdgeInsets.all(15),
                              child: CardLoading(
                                height: 100,
                                borderRadius:
                                    BorderRadius.all(Radius.circular(10)),
                                margin: EdgeInsets.only(bottom: 10),
                              ),
                            );
                          },
                        ),
                      )
                    : Expanded(
                        child: ListView.builder(
                          itemCount: _cartItems.length,
                          itemBuilder: (context, index) {
                            final item = _cartItems[index];
                            if (item == null || item['id'] == null) {
                              return const SizedBox.shrink();
                            }

                            return Slidable(
                              endActionPane: ActionPane(
                                motion: const ScrollMotion(),
                                children: [
                                  GestureDetector(
                                    onTap: () => _removeFromCart(item['id']),
                                    child: Container(
                                      height: 40,
                                      width: 40,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color.fromRGBO(89, 57, 241, 1),
                                      ),
                                      child: const Icon(
                                          Icons.delete_outline_outlined,
                                          color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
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
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 80,
                                        width: 80,
                                        clipBehavior: Clip.antiAlias,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                        ),
                                        child: Image.network(
                                          item['imageUrl'] ?? '',
                                          fit: BoxFit.cover,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
                                                  const Icon(Icons.error),
                                        ),
                                      ),
                                      const SizedBox(width: 20),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item['productName'] ??
                                                  'Unknown Product',
                                              style: GoogleFonts.inter(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              "Type: ${item['productType'] ?? 'N/A'}",
                                              style: GoogleFonts.inter(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Text(
                                              "₹${item['productPrice'] ?? '0'}",
                                              style: GoogleFonts.inter(
                                                fontSize: 15,
                                                fontWeight: FontWeight.w400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                Container(
                  color: Colors.white,
                  height: 80,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(
                            left: 20, top: 20, bottom: 20),
                        child: Text(
                          "TotalPrice : ₹${_calculateTotalPrice().toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (_cartItems.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CartOrders(
                                  userId:
                                      (FirebaseAuth.instance.currentUser?.uid)!,
                                  productName: _cartItems[0]!['productName'],
                                  productPrice:
                                      (_calculateTotalPrice()).toString(),
                                  productWeight:
                                      _cartItems[0]!['productWeight'],
                                  productImage: _cartItems[0]!['imageUrl'],
                                ),
                              ),
                            );
                          } else {
                            _showSnackBar('Your cart is empty.');
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 30),
                          child: Container(
                            height: 60,
                            width: 140,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              gradient: const LinearGradient(
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                                colors: [
                                  Color.fromRGBO(6, 40, 30, 1),
                                  Color.fromRGBO(12, 81, 61, 1),
                                ],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                "Place Order",
                                style: TextStyle(
                                    fontSize: 20, color: Colors.white),
                              ),
                            ),
                          ),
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
