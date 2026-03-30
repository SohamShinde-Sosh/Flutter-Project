import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:project/gnav_bar.dart/nav_bar.dart';

import 'package:project/view/AdminUI/admin_ui.dart';
import 'package:project/view/home_Page_UI.dart';
import 'package:project/view/sign_up.dart';

class Loginpage extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  Loginpage({super.key});

  // Function to handle login
  Future<void> _login(BuildContext context) async {
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      // Show error message if fields are empty
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter email and password')),
      );
      return;
    }

    try {
      // Authenticate user with Firebase
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password);

      // Get a reference to the user's document in Firestore
      DocumentReference userDocRef = FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid);

      // Check if user document exists
      DocumentSnapshot userDoc = await userDocRef.get();

      if (!userDoc.exists) {
        // If the user document doesn't exist, create it with initial fields
        await userDocRef.set({
          'uid': userCredential.user!.uid,
          'email': email,
          'name': userCredential.user!.displayName ??
              '', // Assuming name is stored in Firebase Auth
          'role': 'user', // Default role can be 'user' or modify as needed
          'favourites': [], // Initialize with an empty list for product IDs
          'cart': [], // Initialize with an empty list for cart items
          'orders': [], // Initialize with an empty list for order history
          'address': '', // .
        });
      } else {
        // Ensure required fields are added if missing
        Map<String, dynamic> updates = {};

        // Safely access userDoc data
        final Map<String, dynamic>? userData =
            userDoc.data() as Map<String, dynamic>?;

        if (userData != null) {
          if (!userData.containsKey('uid')) {
            updates['uid'] = userCredential.user!.uid;
          }
          if (!userData.containsKey('email')) {
            updates['email'] = email;
          }
          if (!userData.containsKey('name')) {
            updates['name'] = userCredential.user!.displayName ?? '';
          }
          if (!userData.containsKey('favourites')) {
            updates['favourites'] = [];
          }
          if (!userData.containsKey('cart')) {
            updates['cart'] = [];
          }
          if (!userData.containsKey('orders')) {
            updates['orders'] = [];
          }
          if (!userData.containsKey('address')) {
            updates['address'] = ''; //.
          }

          if (updates.isNotEmpty) {
            await userDocRef.update(updates);
          }
        }
      }

      // Check user role in Firestore
      if (userDoc.exists && userDoc['role'] == 'admin') {
        // Navigate to admin home page
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const AdminScreen()),
        );
      } else {
        // Navigate to regular user home page
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => NavBar(
                // child: const home_Page(),
                // drawer: ListView(
                //   children: [
                //     ListTile(title: Text("Home")),
                //     ListTile(title: Text("Profile")),
                //     ListTile(title: Text("Settings")),
                //   ],
                // ),
                ),
          ),
        );
      }
    } catch (e) {
      // Show error message if login fails
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Login failed. Please check your credentials.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Image with Faded Effect
          Opacity(
            opacity: 0.4, // Adjust this value for the fade effect
            child: Container(
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                      "https://cdn.shopify.com/s/files/1/0665/6222/8454/files/Kiara_Advani_wedding_jewellery_480x480.jpg?v=1681196092"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Card with transparency for login content
                    Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      color: Colors.white.withOpacity(0.6), // Translucent card
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          children: [
                            const CircleAvatar(
                              radius: 50,
                              backgroundImage:
                                  AssetImage('assets/Nysa_logo.jpg'),
                            ),
                            const SizedBox(height: 20),
                            Center(
                              child: DefaultTextStyle(
                                style: const TextStyle(
                                  fontSize: 28.0,
                                  fontWeight: FontWeight.bold,
                                  color: Color.fromARGB(255, 9, 50, 9),
                                ),
                                child: AnimatedTextKit(
                                  animatedTexts: [
                                    WavyAnimatedText('Welcome to NYSA'),
                                  ],
                                  isRepeatingAnimation: true,
                                  onTap: () {},
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              "Sign in to continue",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black54,
                              ),
                            ),
                            const SizedBox(height: 40),
                            // Email field
                            TextField(
                              controller: emailController,
                              decoration: InputDecoration(
                                labelText: 'Email',
                                prefixIcon: const Icon(Icons.email),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              keyboardType: TextInputType.emailAddress,
                            ),
                            const SizedBox(height: 20),
                            // Password field
                            TextField(
                              controller: passwordController,
                              decoration: InputDecoration(
                                labelText: 'Password',
                                prefixIcon: const Icon(Icons.lock),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10.0),
                                ),
                              ),
                              obscureText: true,
                            ),
                            const SizedBox(height: 30),
                            // Login button
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                onPressed: () => _login(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      Color.fromARGB(255, 1, 56, 3),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 16.0),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                child: const Text(
                                  'Login',
                                  style: TextStyle(
                                    fontSize: 18.0,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Forgot password text
                            TextButton(
                              onPressed: () {
                                // Implement forgot password logic here
                              },
                              child: const Text(
                                "Forgot Password?",
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            // Sign up text
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text("Don't have an account? "),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => SignupPage()),
                                    );
                                  },
                                  child: const Text(
                                    "Sign Up",
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 6, 61, 8),
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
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
