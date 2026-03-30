// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:project/view/address_page.dart';
// import 'package:project/view/payment_succesful.dart';
// import 'package:slider_button/slider_button.dart';

// class OrderSummary extends StatefulWidget {
//   final String productName;
//   final String productPrice;
//   final String productWeight;
//   final String productImage;

//   const OrderSummary({
//     Key? key,
//     required this.productName,
//     required this.productPrice,
//     required this.productWeight,
//     required this.productImage,
//   }) : super(key: key);

//   @override
//   State<OrderSummary> createState() => _OrderSummaryState();
// }

// class _OrderSummaryState extends State<OrderSummary> {
//   double totalpayment = 0;
//   int _count = 1;

//   @override
//   Widget build(BuildContext context) {
//     double pricePerItem = double.tryParse(widget.productPrice) ?? 0.0;
//     double totalPrice = pricePerItem * _count;

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text(
//           "Order Summary",
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),
//         leading: GestureDetector(
//           onTap: () => Navigator.pop(context),
//           child:
//               const Icon(Icons.arrow_back_ios, size: 35, color: Colors.white),
//         ),
//         toolbarHeight: 80.0,
//         flexibleSpace: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.centerLeft,
//               end: Alignment.centerRight,
//               colors: [
//                 Color.fromRGBO(6, 40, 30, 1),
//                 Color.fromRGBO(12, 81, 61, 1),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: Column(
//         children: [
//           const SizedBox(height: 10),
//           _buildAddressSection(),
//           const SizedBox(height: 10),
//           Expanded(
//             child: ListView.builder(
//               itemCount: 4, // Only 1 product for now
//               itemBuilder: (context, index) {
//                 return _buildProductTile(totalPrice);
//               },
//             ),
//           ),
//           _buildPaymentSection(),
//         ],
//       ),
//       backgroundColor: const Color.fromARGB(255, 233, 231, 231),
//     );
//   }

//   Widget _buildAddressSection() {
//     return Container(
//       color: Colors.white,
//       padding: const EdgeInsets.all(8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               const Text(
//                 "Deliver to:",
//                 style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
//               ),
//               const Spacer(),
//               GestureDetector(
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => const AddressPage()),
//                   );
//                 },
//                 child: Container(
//                   height: 30,
//                   width: 60,
//                   decoration: BoxDecoration(
//                     border: Border.all(
//                       color: const Color.fromARGB(255, 164, 162, 162),
//                       width: 1.0,
//                     ),
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       "Change",
//                       style: TextStyle(
//                         fontWeight: FontWeight.w500,
//                         color: Colors.blue,
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           const Text(
//             "Aditya Shinde",
//             style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//           ),
//           const SizedBox(height: 10),
//           const Text(
//               "Address: Some street, Some city, State, Zip code, Country."),
//           const SizedBox(height: 10),
//           const Text("+91 93706 95952"),
//         ],
//       ),
//     );
//   }

//   Widget _buildProductTile(double totalPrice) {
//     return Padding(
//       padding: const EdgeInsets.all(8.0),
//       child: Container(
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(20),
//           color: Colors.white,
//         ),
//         padding: const EdgeInsets.all(10),
//         child: Row(
//           children: [
//             Container(
//               height: 110,
//               width: 110,
//               decoration: BoxDecoration(
//                 image: DecorationImage(
//                   image: NetworkImage(widget.productImage),
//                   fit: BoxFit.cover,
//                 ),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//             ),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     widget.productName,
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   Text("Weight: ${widget.productWeight} gms"),
//                   const SizedBox(height: 10),
//                   Row(
//                     children: [
//                       _buildQuantitySelector(),
//                       const SizedBox(width: 20),
//                     ],
//                   ),
//                   SizedBox(
//                     height: 7,
//                   ),
//                   Text(
//                     "Price: ₹${totalPrice.toStringAsFixed(2)}",
//                     style: const TextStyle(
//                       fontSize: 16,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                   const SizedBox(height: 5),
//                   const Text("Delivery in 2 Days"),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildQuantitySelector() {
//     return Container(
//       height: 30,
//       width: 110,
//       decoration: BoxDecoration(
//         border: Border.all(color: const Color(0xFF093D2E)),
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//         children: [
//           IconButton(
//             icon: const Icon(Icons.remove, size: 16, color: Color(0xFF093D2E)),
//             onPressed: () {
//               setState(() {
//                 if (_count > 1) _count--;
//               });
//             },
//           ),
//           Text(
//             "$_count",
//             style: GoogleFonts.quicksand(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//               color: const Color(0xFF093D2E),
//             ),
//           ),
//           IconButton(
//             icon: const Icon(Icons.add, size: 16, color: Color(0xFF093D2E)),
//             onPressed: () {
//               setState(() {
//                 _count++;
//               });
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPaymentSection() {
//     return Container(
//       color: Colors.white,
//       padding: const EdgeInsets.all(15),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Image.asset("assets/gpay.png", height: 40, width: 40),
//               const SizedBox(width: 10),
//               const Text(
//                 "Pay using Google Pay",
//                 style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
//               ),
//             ],
//           ),
//           const SizedBox(height: 20),
//           SizedBox(
//             width: 350,
//             child: SliderButton(
//               action: () async {
//                 // Add a small delay or perform any necessary logic before navigating
//                 await Future.delayed(Duration(milliseconds: 200));

//                 if (context.mounted) {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                         builder: (context) => const PaymentSuccesful()),
//                   );
//                 }
//               },
//               label: Center(
//                 child: Text(
//                   "Slide to Pay | ${totalpayment}",
//                   style: TextStyle(
//                     color: Color(0xff4a4a4a),
//                     fontWeight: FontWeight.w500,
//                     fontSize: 17,
//                   ),
//                 ),
//               ),
//               icon: const Icon(Icons.arrow_forward_ios),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project/view/address_page.dart';
import 'package:project/view/order_model.dart';
import 'package:project/view/orderscreen.dart';
import 'package:project/view/payment_succesful.dart';
import 'package:slider_button/slider_button.dart';

class OrderSummary extends StatefulWidget {
  final String productName;
  final String productPrice;
  final String productWeight;
  final String productImage;

  const OrderSummary({
    Key? key,
    required this.productName,
    required this.productPrice,
    required this.productWeight,
    required this.productImage,
  }) : super(key: key);

  @override
  State<OrderSummary> createState() => _OrderSummaryState();
}

class _OrderSummaryState extends State<OrderSummary> {
  // final List<Order> _orders = [];
  double totalpayment = 0;
  int _count = 1;
  Map<String, dynamic>? _addressData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Initialize the total payment with the initial price
    totalpayment = _calculateTotalPrice();
    _fetchAddress();
  }

  // Method to fetch address from Firestore
  Future<void> _fetchAddress() async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        throw Exception("User not logged in.");
      }

      // Fetch user's document from Firestore
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .get();

      // Ensure the document exists
      if (!userDoc.exists) {
        throw Exception("User document does not exist.");
      }

      // Safely cast the data and extract the address
      Map<String, dynamic>? userData = userDoc.data() as Map<String, dynamic>?;

      setState(() {
        _addressData = userData?['address'] as Map<String, dynamic>? ??
            {}; // Default to empty map
        _isLoading = false;
      });
    } catch (e) {
      print("Error fetching address: $e");
      setState(() {
        _isLoading = false; // Stop loading even on error
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Failed to fetch address: $e")),
      );
    }
  }

  double _calculateTotalPrice() {
    double pricePerItem = double.tryParse(widget.productPrice) ?? 0.0;
    return pricePerItem * _count;
  }

  @override
  Widget build(BuildContext context) {
    double pricePerItem = double.tryParse(widget.productPrice) ?? 0.0;
    double totalPrice = pricePerItem * _count;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Order Summary",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child:
              const Icon(Icons.arrow_back_ios, size: 35, color: Colors.white),
        ),
        toolbarHeight: 80.0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Color.fromRGBO(6, 40, 30, 1),
                Color.fromRGBO(12, 81, 61, 1),
              ],
            ),
          ),
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),
          _buildAddressSection(),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: 1, // Only 1 product for now
              itemBuilder: (context, index) {
                return _buildProductTile(totalPrice);
              },
            ),
          ),
          _buildPaymentSection(),
        ],
      ),
      backgroundColor: const Color.fromARGB(255, 233, 231, 231),
    );
  }

  Widget _buildAddressSection() {
    setState(() {});
    if (_addressData == null || _addressData!.isEmpty) {
      return Center(
        child: SizedBox(
          width: 150,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddressPage()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 1, 56, 3),
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            child: const Text(
              'Add Address',
              style: TextStyle(
                fontSize: 18.0,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text(
                "Deliver to:",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
              ),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const AddressPage()),
                  );
                },
                child: Container(
                  height: 40,
                  width: 120,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color.fromARGB(255, 164, 162, 162),
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Center(
                    child: Row(
                      children: [
                        Icon(Icons.add),
                        Text(
                          "  Add Address",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            _addressData?['fullName'] ?? "Name not available",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 10),
          Text(
            "${_addressData?['house']}, ${_addressData?['road']}, ${_addressData?['city']}, ${_addressData?['state']} - ${_addressData?['pincode']}",
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text("+91 ${_addressData?['phone'] ?? 'Phone not available'}"),
              Spacer(),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const AddressPage()),
                  );
                },
                child: Container(
                  height: 40,
                  width: 90,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color.fromARGB(255, 164, 162, 162),
                      width: 1.0,
                    ),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Center(
                    child: Row(
                      children: [
                        Icon(Icons.edit),
                        Text(
                          "  Change",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductTile(double totalPrice) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            Container(
              height: 110,
              width: 110,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(widget.productImage),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.productName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text("Weight: ${widget.productWeight} gms"),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _buildQuantitySelector(),
                      const SizedBox(width: 20),
                    ],
                  ),
                  const SizedBox(
                    height: 7,
                  ),
                  Text(
                    "Price: ₹${totalPrice.toStringAsFixed(2)}",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text("Delivery in 2 Days"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuantitySelector() {
    return Container(
      height: 30,
      width: 110,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF093D2E)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            icon: const Icon(Icons.remove, size: 16, color: Color(0xFF093D2E)),
            onPressed: () {
              setState(() {
                if (_count > 1) {
                  _count--;
                  totalpayment = _calculateTotalPrice(); // Update total payment
                }
              });
            },
          ),
          Text(
            "$_count",
            style: GoogleFonts.quicksand(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF093D2E),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add, size: 16, color: Color(0xFF093D2E)),
            onPressed: () {
              setState(() {
                _count++;
                totalpayment = _calculateTotalPrice(); // Update total payment
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentSection() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(15),
      child: Column(
        children: [
          Row(
            children: [
              Image.asset("assets/gpay.png", height: 40, width: 40),
              const SizedBox(width: 10),
              const Text(
                "Pay using Google Pay",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: 350,
            child: SliderButton(
              action: () async {
                try {
                  // Authenticate user (assuming the user is already logged in)
                  final currentUser = FirebaseAuth.instance.currentUser;

                  if (currentUser == null) {
                    throw Exception("User not logged in.");
                  }

                  // Fetch the user's document to get the name
                  DocumentSnapshot userDoc = await FirebaseFirestore.instance
                      .collection('users')
                      .doc(currentUser.uid)
                      .get();

// Safely cast the data to a Map<String, dynamic>
                  Map<String, dynamic>? userData =
                      userDoc.data() as Map<String, dynamic>?;

// Access the name field safely, default to 'Unknown User' if not found
                  String userName = userData?['name'] ?? 'Unknown User';

                  // Prepare order details directly for orders list
                  Map<String, dynamic> orderData = {
                    'orderDate': DateTime.now().toIso8601String(),
                    'productName': widget.productName,
                    'productPrice': widget.productPrice,
                    'productWeight': widget.productWeight,
                    'productImage': widget.productImage,
                    'quantity': _count,
                    'totalAmount': totalpayment.toStringAsFixed(2),
                    'userName': userName, // Add the user's name
                  };

                  // Add the order to the "orders" collection
                  await FirebaseFirestore.instance
                      .collection('orders')
                      .add(orderData);

                  // Add order to the user's document in Firestore
                  DocumentReference userDocRef = FirebaseFirestore.instance
                      .collection('users')
                      .doc(currentUser.uid);

                  await userDocRef.update({
                    'orders': FieldValue.arrayUnion(
                        [orderData]), // Add directly to orders
                  });

                  // Navigate to the Payment Successful screen
                  if (context.mounted) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PaymentSuccesful(),
                      ),
                    );
                  }
                } catch (e) {
                  // Handle errors gracefully
                  print("Error adding order: $e");
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Failed to place order: $e")),
                  );
                }
              },
              label: Center(
                child: Text(
                  "Slide to Pay | ₹${totalpayment.toStringAsFixed(2)}",
                  style: const TextStyle(
                    color: Color(0xff4a4a4a),
                    fontWeight: FontWeight.w500,
                    fontSize: 17,
                  ),
                ),
              ),
              icon: const Icon(Icons.arrow_forward_ios),
            ),
          ),
        ],
      ),
    );
  }
}
