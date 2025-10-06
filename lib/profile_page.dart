import 'dart:io';

import 'package:flutter/material.dart';
import 'package:nearbuddy/chat_page.dart';
import 'package:nearbuddy/connection_success_card.dart';
import 'package:nearbuddy/custom_providers.dart';
import 'package:nearbuddy/search_page.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFA738FF),
      body: SafeArea(
        child: Consumer<UserProvider>(
          builder: (BuildContext context, UserProvider value, Widget? child) {

            final profileData = value.user;

            return SingleChildScrollView(
              child: Column(
                children: [
                  // Header Row: Title & Edit Button
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Profile",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            // TODO: Handle edit action
                          },
                          child: Image.asset(
                            'assets/edit_pencil.png',
                            width: 40,
                            height: 40,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Profile Image
                  CircleAvatar(
                    radius: 75,
                    backgroundColor: Colors.white,
                    child: CircleAvatar(
                      radius: 70,
                      backgroundImage: profileData!.photoUrl == null ? AssetImage('assets/profile_image.png') : NetworkImage(profileData.photoUrl!),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // White Background Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.only(bottom: 100),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),

                        // Name
                        Text(
                          profileData.name!,///TODO: Replace with provider
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Gender & Birthday in Grid Style
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                "Gender",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                              Text(
                                "Birthday 🎂",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                profileData.gender!,///TODO: Replace with provider
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFA738FF),
                                ),
                              ),
                              Text(
                                profileData.dob!,///TODO: Replace with provider
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFA738FF),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // About & Interests Card
                        Card(
                          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          child: Padding(
                            padding: const EdgeInsets.all(15),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                const Text(
                                  "About",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  profileData.about!,///TODO: Replace with provider
                                  style: const TextStyle(
                                    fontSize: 17,
                                    color: Colors.black87,
                                  ),
                                ),

                                const SizedBox(height: 30),

                                const Text(
                                  "Interests",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 16),

                                // Interests Wrap (Chips)
                                Wrap(
                                  spacing: 8.0,
                                  runSpacing: 8.0,
                                  children: profileData.interests!.map((interest) {
                                    return Chip(
                                      label: Text(interest),
                                      backgroundColor: Colors.purple[100],
                                      labelStyle: const TextStyle(color: Colors.black),
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          ),
                        ),
                        
                        ElevatedButton(
                          onPressed: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> SearchPage()));
                            // Navigator.push(context, MaterialPageRoute(builder: (context)=> ConnectionSuccessCard(title: title, message: message, compatibility: compatibility, onChatPressed: onChatPressed)));
                          },
                          child: Text('check Connections'),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            );
          },

        ),
      ),
    );
  }
}
