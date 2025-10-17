import 'package:flutter/material.dart';

void main() {
  runApp(ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.deepPurple[50],
        appBar: AppBar(
          title: Text("My Profile Card"),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 9, 219, 226),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/images/profile.jpg'),
              ),
              SizedBox(height: 12),
              Text(
                "Nadunga Voilet Masha",
                style: TextStyle( 
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 163, 9, 130),
                ),
              ),
              Text(
                "Mobile App Developer",
                style: TextStyle(
                  fontSize: 16,
                  letterSpacing: 1.2,
                  color: const Color.fromARGB(255, 226, 13, 13),
                ),
              ),
              SizedBox(height: 20),
              Divider(thickness: 1, indent: 40, endIndent: 40),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.phone, color: const Color.fromARGB(255, 163, 9, 130)),
                  SizedBox(width: 8),
                  Text("+256 704321819"),
                ],
              ),
              SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.email, color: const Color.fromARGB(255, 179, 27, 115)),
                  SizedBox(width: 8),
                  Text("violetmasha1819@gmail.com"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
