// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// void main() {
//   runApp(ContactUsPage());
// }

// class ContactUsPage extends StatelessWidget {
//   final TextEditingController _nameController = TextEditingController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _messageController = TextEditingController();

//   // Replace this URL with your actual Instagram profile link
//   final String instagramUrl = 'https://www.instagram.com/your_instagram_id/';

//   ContactUsPage({super.key});

//   void _launchInstagram() async {
//     if (await canLaunch(instagramUrl)) {
//       await launch(instagramUrl);
//     } else {
//       throw 'Could not launch $instagramUrl';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         appBar: AppBar(
//           title: const Text('Contact Us',
//           style: TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w700
//           ),),
//           backgroundColor: const Color.fromRGBO(6, 40, 30, 1), // Dark green
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Name TextField
//               TextField(
//                 controller: _nameController,
//                 decoration: InputDecoration(
//                   labelText: 'Name',
//                   prefixIcon: const Icon(Icons.person, color: Color.fromRGBO(12, 81, 61, 1)),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 16.0),

//               // Email TextField
//               TextField(
//                 controller: _emailController,
//                 decoration: InputDecoration(
//                   labelText: 'Email',
//                   prefixIcon: const Icon(Icons.email, color: Color.fromRGBO(12, 81, 61, 1)),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                 ),
//                 keyboardType: TextInputType.emailAddress,
//               ),
//               const SizedBox(height: 16.0),

//               // Phone Number TextField
//               TextField(
//                 controller: _phoneController,
//                 decoration: InputDecoration(
//                   labelText: 'Phone Number',
//                   prefixIcon: const Icon(Icons.phone, color: Color.fromRGBO(12, 81, 61, 1)),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                 ),
//                 keyboardType: TextInputType.phone,
//               ),
//               const SizedBox(height: 16.0),

//               // Message TextField
//               TextField(
//                 controller: _messageController,
//                 decoration: InputDecoration(
//                   labelText: 'Message',
//                   prefixIcon: const Icon(Icons.message, color: Color.fromRGBO(12, 81, 61, 1)),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(8.0),
//                   ),
//                 ),
//                 maxLines: 5,
//               ),
//               const SizedBox(height: 24.0),

//               // Submit Button
//               Center(
//                 child: ElevatedButton(
//                   onPressed: () {
//                     // Handle submit logic here
//                     String name = _nameController.text;
//                     String email = _emailController.text;
//                     String phone = _phoneController.text;
//                     String message = _messageController.text;

//                     // You can add functionality to send data to a server or display a confirmation message.
//                   },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color.fromRGBO(12, 81, 61, 1), // Light green
//                     padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(8.0),
//                     ),
//                   ),
//                   child: const Text(
//                     'Submit',
//                     style: TextStyle(
//                       fontSize: 18.0,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 32.0),

//               // Instagram Follow Button
//               Center(
//                 child: IconButton(
//                   icon: const Icon(Icons.photo_camera, color: Color.fromRGBO(12, 81, 61, 1), size: 40),
//                   onPressed: _launchInstagram,
//                   tooltip: 'Follow us on Instagram',
//                 ),
//               ),
//               Center(
//                 child: TextButton(
//                   onPressed: _launchInstagram,
//                   child: const Text(
//                     "Follow us on Instagram",
//                     style: TextStyle(
//                       fontSize: 16.0,
//                       color: Color.fromRGBO(12, 81, 61, 1),
//                       decoration: TextDecoration.underline,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(ContactUsPage());
// }

class Contact extends StatefulWidget {
  Contact({super.key});

  @override
  State<Contact> createState() => _ContactState();
}

class _ContactState extends State<Contact> {
  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _phoneController = TextEditingController();

  final TextEditingController _messageController = TextEditingController();

  void _submitForm(BuildContext context) async {
    String name = _nameController.text.trim();
    String email = _emailController.text.trim();
    String phone = _phoneController.text.trim();
    String message = _messageController.text.trim();

    if (name.isEmpty || email.isEmpty || message.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all required fields.")),
      );
      return;
    }

    try {
      // Save data to Firestore
      await FirebaseFirestore.instance.collection('ContactSubmissions').add({
        'name': name,
        'email': email,
        'phone': phone,
        'message': message,
        'timestamp': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Thank you for contacting us!")),
      );

      // Clear the form
      _nameController.clear();
      _emailController.clear();
      _phoneController.clear();
      _messageController.clear();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Submission failed: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Contact Us',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color.fromRGBO(6, 40, 30, 1),
        ),
        body: Stack(
          children: [
            Opacity(
              opacity: 0.3, // Adjust this value for the fade effect
              child: Container(
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                        "https://st4.depositphotos.com/26272580/31072/v/450/depositphotos_310724682-stock-illustration-contact-us-woman-with-headphones.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16.0),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16.0),
                  TextField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: 'Phone Number',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16.0),
                  TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      labelText: 'Message',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    maxLines: 5,
                  ),
                  const SizedBox(height: 24.0),
                  ElevatedButton(
                    // style: ButtonStyle(
                    //   backgroundColor: WidgetStatePropertyAll(Color.fromARGB(255, 13, 70, 15)),
                    // ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 15, 65, 17),
                      padding: const EdgeInsets.only(
                          top: 10, bottom: 10, left: 60, right: 60),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    onPressed: () async {
                      _submitForm(context);
                    },
                    child: const Text("Submit",
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                        )),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
